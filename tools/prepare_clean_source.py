#!/usr/bin/env python3
"""
Deterministic Phase A AS3 source cleaner for WR3D Option A.

Populates wr3d-as3-repo/src/ from Game_extracted/scripts/, excluding the 233
asset/ByteArrayAsset classes that live in libs/Game_assets.swc, and cleans
src/Game_fla/MainTimeline.as for strict mxmlc compilation + pure-AS3 ScreenRouter.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import sys
from pathlib import Path

ROOT_KEEP_FILES = {"GameVer.as", "GameInputControlName.as"}
COPY_PACKAGES = ("Game_fla", "flare", "deng", "mx", "com")

# Local variable injections: function_name -> list of (var_name, declaration_line)
LOCAL_VAR_INJECTIONS: dict[str, list[tuple[str, str]]] = {
    "ApplyLimb": [("id", "         var id:int = 0;\n")],
    "UpdateLimb": [("id", "         var id:int = 0;\n")],
    "UpdateModelVisibility": [("id", "         var id:int = 0;\n")],
    "LoadAnimations": [("id", "         var id:int = 0;\n")],
    "AssignOpponent": [("f", "         var f:int = 0;\n")],
    "DescribeTitle": [("f", "         var f:int = 0;\n")],
    "GenerateRelationships": [("f", "         var f:int = 0;\n")],
    "CareerPromos": [("f", "         var f:int = 0;\n")],
    "SpontaneousPromos": [("f", "         var f:int = 0;\n")],
    "PostMatchAngles": [("f", "         var f:int = 0;\n")],
    "AddEvent": [
        ("f", "         var f:int = 0;\n"),
        ("leader", "         var leader:int = 0;\n"),
    ],
    "GroundMoves": [("point", "         var point:int = 0;\n")],
    "MMAMoves": [("point", "         var point:int = 0;\n")],
    "CardScreen": [("colour", "         var colour:uint = 0;\n")],
    "CharSelectScreen": [("colour", "         var colour:uint = 0;\n")],
    "MatchSetupScreen": [("colour", "         var colour:uint = 0;\n")],
    "SearchScreen": [("colour", "         var colour:uint = 0;\n")],
    "EditScreen": [
        ("colour", "         var colour:uint = 0;\n"),
        ("c", "         var c:int = 0;\n"),
    ],
    "AutoRef": [("leader", "         var leader:int = 0;\n")],
    "RankTVShows": [("leader", "         var leader:int = 0;\n")],
    "ManageAnimations": [("leader", "         var leader:int = 0;\n")],
    "CornerMoves": [("c", "         var c:int = 0;\n")],
    "ManagePromos": [("expression", "         var expression:int = 0;\n")],
}

CLASS_FIELD_BLOCK = """      public var _router:ScreenRouter;

      public var _context:GameContext;

      public var negDate:int = 0;

      public var negMatch:int = 0;

      public var negGimmick:int = 0;

      public var adSize:* = null;

      public var alignX:* = null;

      public var alignY:* = null;

      public var align:* = null;

      public var matchScorer:int = 0;

      public var no_portraits:int = 0;

      public var gWarning:MovieClip = null;

      public var adColonyZone:String = "";

      public var adAndroidInterID:String = "";

      public var adiOSInterID:String = "";

      public var arenaSetup:int = 0;

      public var gamActive:int = 0;

      public var arenaRing:int = 0;

      public var fileDir:URLRequest = null;

"""

FRAME20_NAMEBOX_INIT = """         if (this.NameOutline == null)
         {
            this.NameOutline = new TextField();
            this.NameOutline.type = TextFieldType.DYNAMIC;
            this.NameOutline.width = 200;
            this.NameOutline.height = 30;
            this.NameOutline.selectable = false;
            this.NameOutline.textColor = 0;
         }
         if (this.NameOutline.parent != this)
         {
            addChild(this.NameOutline);
         }
         if (this.NameBox == null)
         {
            this.NameBox = new TextField();
            this.NameBox.type = TextFieldType.INPUT;
            this.NameBox.width = 200;
            this.NameBox.height = 30;
            this.NameBox.maxChars = 24;
            this.NameBox.textColor = 16777215;
         }
         if (this.NameBox.parent != this)
         {
            addChild(this.NameBox);
         }
"""


def is_swc_asset_file(path: Path) -> bool:
    txt = path.read_text(encoding="utf-8", errors="ignore")
    return "extends ByteArrayAsset" in txt or "[Embed" in txt


def copy_sources(extracted_scripts: Path, dst_src: Path) -> dict[str, int]:
    stats = {
        "copied": 0,
        "skipped_root_stubs": 0,
        "skipped_embed_assets": 0,
    }
    dst_src.mkdir(parents=True, exist_ok=True)

    # 1. Root-level .as files: only copy GameVer.as & GameInputControlName.as
    for entry in sorted(extracted_scripts.iterdir()):
        if entry.is_file() and entry.suffix == ".as":
            if entry.name in ROOT_KEEP_FILES:
                shutil.copy2(entry, dst_src / entry.name)
                stats["copied"] += 1
            else:
                stats["skipped_root_stubs"] += 1

    # 2. Package directories: Game_fla, flare, deng, mx, com
    for pkg in COPY_PACKAGES:
        pkg_src = extracted_scripts / pkg
        if not pkg_src.is_dir():
            continue
        for root, _, files in os.walk(pkg_src):
            root_path = Path(root)
            for fname in sorted(files):
                if not fname.endswith(".as"):
                    continue
                src_file = root_path / fname
                if is_swc_asset_file(src_file):
                    stats["skipped_embed_assets"] += 1
                    continue
                rel = src_file.relative_to(extracted_scripts)
                out_file = dst_src / rel
                out_file.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src_file, out_file)
                stats["copied"] += 1

    return stats


def inject_local_vars(lines: list[str]) -> tuple[list[str], int]:
    """Inject local var declarations at the start of specific function bodies."""
    out: list[str] = []
    injected = 0
    pending_decls: list[tuple[str, str]] | None = None
    fn_re = re.compile(
        r"^\s*(?:public|private|protected|internal)?\s*function\s+(\w+)\s*\("
    )

    for line in lines:
        out.append(line)
        m = fn_re.match(line)
        if m:
            fname = m.group(1)
            if fname in LOCAL_VAR_INJECTIONS:
                pending_decls = LOCAL_VAR_INJECTIONS[fname]
        if pending_decls is not None and line.strip() == "{":
            for _var_name, decl_line in pending_decls:
                out.append(decl_line)
                injected += 1
            pending_decls = None

    return out, injected


def clean_main_timeline(main_timeline_path: Path) -> dict[str, int]:
    text = main_timeline_path.read_text(encoding="utf-8", errors="ignore")
    # Normalize line endings to LF for deterministic processing
    text = text.replace("\r\n", "\n")

    counts = {
        "broken_imports_removed": 0,
        "frame_scripts_replaced": 0,
        "frames_made_public": 0,
        "scene_gotos_replaced": 0,
        "for_each_typed": 0,
        "local_vars_injected": 0,
        "namebox_init_added": 0,
        "namebox_remove_guarded": 0,
    }

    # (a) Remove broken imports & add ScreenRouter + GameContext imports
    for bad in ("   import flash.display3d.*;\n", "   import game_fla.*;\n"):
        if bad in text:
            text = text.replace(bad, "")
            counts["broken_imports_removed"] += 1

    anchor_import = "   import flash.utils.*;\n"
    if anchor_import not in text:
        raise RuntimeError("Could not find anchor import 'import flash.utils.*;'")
    router_imports = (
        "   import wr3d.core.GameContext;\n"
        "   import wr3d.core.ScreenRouter;\n"
    )
    if "import wr3d.core.ScreenRouter;" not in text:
        text = text.replace(anchor_import, anchor_import + router_imports, 1)

    # (b) Add class fields right before constructor
    ctor_anchor = "      public function MainTimeline()\n"
    if ctor_anchor not in text:
        raise RuntimeError("Could not find MainTimeline constructor")
    text = text.replace(ctor_anchor, CLASS_FIELD_BLOCK + ctor_anchor, 1)

    # (d) Replace addFrameScript(...) in MainTimeline() constructor
    add_frame_re = re.compile(
        r"^(\s*)addFrameScript\([^\n]+\);\n", re.MULTILINE
    )
    def _replace_frame_script(m: re.Match[str]) -> str:
        indent = m.group(1)
        counts["frame_scripts_replaced"] += 1
        return (
            f"{indent}this._router = new ScreenRouter(this);\n"
            f"{indent}this._context = new GameContext(this);\n"
            f"{indent}this._router.boot();\n"
        )
    text = add_frame_re.sub(_replace_frame_script, text, count=1)

    # Make frame1..frame27 public so wr3d.core.ScreenRouter can invoke them
    frame_fn_re = re.compile(
        r"^(\s*)internal function (frame(?:[1-9]|1[0-9]|2[0-7]))\(\):\*",
        re.MULTILINE,
    )
    def _make_frame_public(m: re.Match[str]) -> str:
        counts["frames_made_public"] += 1
        return f"{m.group(1)}public function {m.group(2)}():*"
    text = frame_fn_re.sub(_make_frame_public, text)

    # (e) Replace unqualified gotoAndStop(1, "<SceneName>") with this._router.go("<SceneName>")
    scene_goto_re = re.compile(r'(?<![.\w])gotoAndStop\(\s*1\s*,\s*"([^"]+)"\s*\)')
    def _replace_scene_goto(m: re.Match[str]) -> str:
        counts["scene_gotos_replaced"] += 1
        return f'this._router.go("{m.group(1)}")'
    text = scene_goto_re.sub(_replace_scene_goto, text)

    # (c) Add :XML type annotations to the 5 untyped for-each loops
    for_each_re = re.compile(r"for each \(var (\w+) in ")
    def _type_for_each(m: re.Match[str]) -> str:
        counts["for_each_typed"] += 1
        return f"for each (var {m.group(1)}:XML in "
    text = for_each_re.sub(_type_for_each, text)

    # (f) Instantiate NameBox / NameOutline in frame20 if null, and guard removeChild in EditScreen
    namebox_anchor = "         this.NameBox.scaleX = this.resX;\n"
    if namebox_anchor in text:
        text = text.replace(namebox_anchor, FRAME20_NAMEBOX_INIT + namebox_anchor, 1)
        counts["namebox_init_added"] = 1

    old_remove = (
        "               removeChild(this.NameBox);\n"
        "               removeChild(this.NameOutline);\n"
    )
    new_remove = (
        "               if (this.NameBox != null && this.NameBox.parent == this)\n"
        "               {\n"
        "                  removeChild(this.NameBox);\n"
        "               }\n"
        "               if (this.NameOutline != null && this.NameOutline.parent == this)\n"
        "               {\n"
        "                  removeChild(this.NameOutline);\n"
        "               }\n"
    )
    if old_remove in text:
        text = text.replace(old_remove, new_remove, 1)
        counts["namebox_remove_guarded"] = 1

    # (b-part2) Inject local vars for function-scoped undeclared identifiers
    lines = text.splitlines(keepends=True)
    lines, injected = inject_local_vars(lines)
    counts["local_vars_injected"] = injected

    main_timeline_path.write_text("".join(lines), encoding="utf-8")
    return counts


def main() -> int:
    repo_root = Path(__file__).resolve().parent.parent
    default_extracted = repo_root.parent / "Game_extracted" / "scripts"

    parser = argparse.ArgumentParser(description="Populate and clean wr3d-as3-repo/src/")
    parser.add_argument(
        "--extracted",
        type=Path,
        default=default_extracted,
        help="Path to Game_extracted/scripts",
    )
    parser.add_argument(
        "--dest",
        type=Path,
        default=repo_root / "src",
        help="Destination src/ directory",
    )
    args = parser.parse_args()

    if not args.extracted.is_dir():
        print(f"ERROR: extracted scripts dir not found: {args.extracted}", file=sys.stderr)
        return 1

    copy_stats = copy_sources(args.extracted, args.dest)
    main_timeline = args.dest / "Game_fla" / "MainTimeline.as"
    clean_stats = clean_main_timeline(main_timeline)

    print("Source copy summary:", copy_stats)
    print("MainTimeline clean summary:", clean_stats)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
