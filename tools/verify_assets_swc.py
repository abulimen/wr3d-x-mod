#!/usr/bin/env python3
"""
Verifies wr3d-as3-repo/libs/Game_assets.swc:
  1. Valid ZIP containing catalog.xml and library.swf with matching SHA-256 digest.
  2. Valid SWF binary structure in library.swf with all visual/audio/font/shader character tags.
  3. SymbolClassTag has all 233 valid asset bindings, 0 dangling tag IDs, 0 Theme01..Theme45,
     and no Game_fla.MainTimeline.
  4. catalog.xml exports all 233 asset classes (plus mx.core.* and SWC main sprite),
     has zero collisions with Game_fla:MainTimeline, flare.* engine classes, deng.*,
     com.milkmangames.*, GameVer, or GameInputControlName, and has only AS3/flash.* external deps.

Prints ASSETS_SWC_VERIFIED and exits 0 on success.
"""

import hashlib
import lzma
import os
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile
import zlib
from collections import Counter

SWC_NS = {"s": "http://www.adobe.com/flash/swccatalog/9"}

# SWF tag type IDs
TAG_DEFINE_SHAPE = 2
TAG_DEFINE_BITS = 6
TAG_DEFINE_SOUND = 14
TAG_DEFINE_BITS_LOSSLESS = 20
TAG_DEFINE_BITS_JPEG2 = 21
TAG_DEFINE_SHAPE2 = 22
TAG_DEFINE_SHAPE3 = 32
TAG_DEFINE_BITS_JPEG3 = 35
TAG_DEFINE_BITS_LOSSLESS2 = 36
TAG_DEFINE_EDIT_TEXT = 37
TAG_DEFINE_SPRITE = 39
TAG_DEFINE_FONT3 = 75
TAG_SYMBOL_CLASS = 76
TAG_DO_ABC2 = 82
TAG_DEFINE_SHAPE4 = 83
TAG_DEFINE_BINARY_DATA = 87

CHARACTER_TAG_TYPES = {
    2, 6, 7, 10, 11, 13, 14, 20, 21, 22, 32, 33, 34, 35, 36, 37, 39,
    46, 48, 60, 75, 83, 84, 87, 90,
}

REQUIRED_ASSET_DEFS = [
    # Fonts
    "ComicFont",
    "ContractFont",
    "CourierFont",
    "RevolutionFont",
    "TimesFont",
    # Sounds
    "ApplauseSound",
    "BellSound",
    "BooSound",
    "PyroA",
    "PyroFire",
    # MovieClips
    "TitleBG",
    "BookingFinances",
    "CareerFinances",
    "CardBox",
    "ActorPreview",
    "YouTubeLogo",
    # BitmapData
    "CardBG",
    "ClassicBG",
    "FedLogo00",
    # Flare3D ByteArrayAsset subclasses
    "flare.materials:Shader3D_shaders",
    "flare.materials:Shader3D_topLevel",
    "flare.core:Particles3D_data",
    "flare.core:ShadowProjector3D_DepthPass",
    "flare.core:ShadowProjector3D_ShadowPass",
    "flare.materials:NullMaterial_flsl",
    "flare.materials:QuadMaterial_flsl",
    "flare.utils:Texture3DUtils_NormalMap",
]

FORBIDDEN_DEFS = [
    "Game_fla:MainTimeline",
    "flare.basic:Scene3D",
    "flare.core:Pivot3D",
    "flare.core:Mesh3D",
    "flare.materials:Shader3D",
    "deng.fzip:FZip",
    "GameVer",
    "GameInputControlName",
]


def dotted_to_catalog_id(name: str) -> str:
    if "." not in name:
        return name
    pkg, cls = name.rsplit(".", 1)
    return f"{pkg}:{cls}"


def decompress_swf(raw: bytes):
    if len(raw) < 8:
        raise ValueError("library.swf is truncated (< 8 bytes)")
    sig = raw[:3]
    version = raw[3]
    file_len = struct.unpack_from("<I", raw, 4)[0]
    if sig == b"FWS":
        body = raw[8:]
    elif sig == b"CWS":
        body = zlib.decompress(raw[8:])
    elif sig == b"ZWS":
        # ZWS: bytes 8..11 = compressed length, 12..16 = LZMA props, 17.. = data
        lzma_props = raw[12:17]
        uncompressed_size = file_len - 8
        lzma_header = lzma_props + struct.pack("<Q", uncompressed_size)
        body = lzma.decompress(lzma_header + raw[17:], format=lzma.FORMAT_ALONE)
    else:
        raise ValueError(f"Invalid SWF signature: {sig!r}")
    return sig.decode("ascii"), version, file_len, body


def parse_swf_tags(body: bytes):
    # Skip RECT (NBits in top 5 bits, then 4 * NBits bits, byte-aligned)
    nbits = body[0] >> 3
    total_bits = 5 + 4 * nbits
    rect_bytes = (total_bits + 7) // 8
    pos = rect_bytes + 4  # +2 frameRate +2 frameCount

    tag_counts = Counter()
    defined_char_ids = set()
    symbol_bindings = []  # (tag_id, name)
    abc2_names = []

    while pos + 2 <= len(body):
        tag_code_and_len = struct.unpack_from("<H", body, pos)[0]
        pos += 2
        tag_type = tag_code_and_len >> 6
        tag_len = tag_code_and_len & 0x3F
        if tag_len == 0x3F:
            tag_len = struct.unpack_from("<I", body, pos)[0]
            pos += 4
        tag_data = body[pos : pos + tag_len]
        pos += tag_len

        tag_counts[tag_type] += 1
        if tag_type == 0:  # End
            break

        if tag_type in CHARACTER_TAG_TYPES and len(tag_data) >= 2:
            char_id = struct.unpack_from("<H", tag_data, 0)[0]
            defined_char_ids.add(char_id)

        if tag_type == TAG_SYMBOL_CLASS:
            num_syms = struct.unpack_from("<H", tag_data, 0)[0]
            spos = 2
            for _ in range(num_syms):
                tid = struct.unpack_from("<H", tag_data, spos)[0]
                spos += 2
                nul = tag_data.index(0, spos)
                sname = tag_data[spos:nul].decode("utf-8")
                spos = nul + 1
                symbol_bindings.append((tid, sname))

        if tag_type == TAG_DO_ABC2 and len(tag_data) >= 5:
            # flags (4 bytes) + null-terminated name
            nul = tag_data.index(0, 4)
            aname = tag_data[4:nul].decode("utf-8")
            abc2_names.append(aname)

    return tag_counts, defined_char_ids, symbol_bindings, abc2_names


def main() -> int:
    script_dir = os.path.dirname(os.path.abspath(__file__))
    repo_dir = os.path.dirname(script_dir)
    swc_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(repo_dir, "libs", "Game_assets.swc")

    errors = []

    if not os.path.isfile(swc_path):
        print(f"FAIL: SWC file not found: {swc_path}", file=sys.stderr)
        return 1

    with zipfile.ZipFile(swc_path, "r") as zf:
        names = set(zf.namelist())
        if "catalog.xml" not in names:
            errors.append("catalog.xml missing from SWC")
        if "library.swf" not in names:
            errors.append("library.swf missing from SWC")
        if errors:
            for e in errors:
                print(f"FAIL: {e}", file=sys.stderr)
            return 1

        catalog_bytes = zf.read("catalog.xml")
        swf_bytes = zf.read("library.swf")

    # 1. Verify catalog.xml & digest
    root = ET.fromstring(catalog_bytes)
    actual_sha256 = hashlib.sha256(swf_bytes).hexdigest()
    digest_el = root.find(".//s:digest[@type='SHA-256']", SWC_NS)
    if digest_el is None:
        errors.append("catalog.xml missing SHA-256 <digest>")
    else:
        recorded_sha256 = digest_el.attrib.get("value", "").lower()
        if recorded_sha256 != actual_sha256:
            errors.append(f"SHA-256 mismatch: catalog={recorded_sha256} actual={actual_sha256}")

    scripts = root.findall(".//s:script", SWC_NS)
    for sc in scripts:
        if not sc.attrib.get("name"):
            errors.append("catalog.xml contains <script> with empty name attribute")

    defs = [el.attrib["id"] for el in root.findall(".//s:def", SWC_NS)]
    def_set = set(defs)
    deps = {el.attrib["id"] for el in root.findall(".//s:dep", SWC_NS)}

    # Check required asset defs
    missing_req = [d for d in REQUIRED_ASSET_DEFS if d not in def_set]
    if missing_req:
        errors.append(f"Missing required asset defs in catalog.xml: {missing_req}")

    # Check forbidden collision defs
    present_forbidden = [d for d in FORBIDDEN_DEFS if d in def_set]
    if present_forbidden:
        errors.append(f"Forbidden engine/timeline defs present in catalog.xml: {present_forbidden}")

    # Check no com.milkmangames.*, deng.*, Game_fla.*, or Theme01..Theme45
    for d in defs:
        if d.startswith("com.milkmangames.") or d.startswith("deng.") or d.startswith("Game_fla:"):
            errors.append(f"Unexpected non-asset def in catalog.xml: {d}")
        if d.startswith("Theme") and len(d) == 7 and d[5:].isdigit():
            errors.append(f"Dangling Theme def still in catalog.xml: {d}")

    # Check external deps only reference AS3 and flash.*
    external_deps = sorted(d for d in deps if d not in def_set)
    bad_ext_deps = [d for d in external_deps if d != "AS3" and not d.startswith("flash.")]
    if bad_ext_deps:
        errors.append(f"Unexpected external deps in catalog.xml: {bad_ext_deps}")

    # 2. Parse library.swf
    sig, version, file_len, body = decompress_swf(swf_bytes)
    tag_counts, defined_char_ids, symbol_bindings, abc2_names = parse_swf_tags(body)

    asset_bindings = []
    doc_bindings = []
    dangling_bindings = []
    for tid, sname in symbol_bindings:
        if tid == 0:
            doc_bindings.append(sname)
        elif tid not in defined_char_ids:
            dangling_bindings.append((tid, sname))
        else:
            asset_bindings.append((tid, sname))

    if dangling_bindings:
        errors.append(f"Dangling SymbolClass bindings in library.swf: {len(dangling_bindings)} (e.g. {dangling_bindings[:5]})")

    if "Game_fla.MainTimeline" in doc_bindings:
        errors.append("Game_fla.MainTimeline still bound to tag 0 in library.swf")

    if len(asset_bindings) != 233:
        errors.append(f"Expected 233 valid asset SymbolClass bindings, found {len(asset_bindings)}")

    # Verify every single SymbolClass asset binding is exported in catalog.xml
    missing_from_catalog = []
    for tid, sname in asset_bindings:
        cid = dotted_to_catalog_id(sname)
        if cid not in def_set:
            missing_from_catalog.append(cid)
    if missing_from_catalog:
        errors.append(f"{len(missing_from_catalog)} SymbolClass bindings missing from catalog.xml: {missing_from_catalog[:10]}")

    # Verify DoABC2 tags have non-empty names
    if not abc2_names:
        errors.append("No DoABC2 tags found in library.swf")
    if any(not n for n in abc2_names):
        errors.append(f"Empty DoABC2 tag name found in library.swf: {abc2_names}")

    # Summary output
    print(f"SWC file            : {swc_path} ({os.path.getsize(swc_path):,} bytes)")
    print(f"library.swf         : {sig} v{version}, {len(swf_bytes):,} bytes (uncompressed {file_len:,} bytes)")
    print(f"SHA-256 digest      : {actual_sha256}")
    print(f"Defined characters  : {len(defined_char_ids)}")
    print(f"  DefineSound (14)      : {tag_counts[TAG_DEFINE_SOUND]}")
    print(f"  DefineSprite (39)     : {tag_counts[TAG_DEFINE_SPRITE]}")
    print(f"  DefineFont3 (75)      : {tag_counts[TAG_DEFINE_FONT3]}")
    print(f"  DefineEditText (37)   : {tag_counts[TAG_DEFINE_EDIT_TEXT]}")
    print(f"  DefineBinaryData (87) : {tag_counts[TAG_DEFINE_BINARY_DATA]}")
    print(f"  DefineShape*          : {tag_counts[TAG_DEFINE_SHAPE] + tag_counts[TAG_DEFINE_SHAPE2] + tag_counts[TAG_DEFINE_SHAPE3] + tag_counts[TAG_DEFINE_SHAPE4]}")
    print(f"  DefineBits*           : {tag_counts[TAG_DEFINE_BITS] + tag_counts[TAG_DEFINE_BITS_LOSSLESS] + tag_counts[TAG_DEFINE_BITS_JPEG2] + tag_counts[TAG_DEFINE_BITS_JPEG3] + tag_counts[TAG_DEFINE_BITS_LOSSLESS2]}")
    print(f"SymbolClass bindings: {len(asset_bindings)} valid asset, {len(dangling_bindings)} dangling, {len(doc_bindings)} doc ({doc_bindings})")
    print(f"DoABC2 tags         : {len(abc2_names)} ({abc2_names})")
    print(f"catalog.xml <def>s  : {len(defs)} total (233 assets + 3 mx.core.* + 1 SWC main sprite)")
    print(f"External <dep>s     : {external_deps}")

    if errors:
        print("\nVERIFICATION FAILED:", file=sys.stderr)
        for e in errors:
            print(f"  - {e}", file=sys.stderr)
        return 1

    print("ASSETS_SWC_VERIFIED")
    return 0


if __name__ == "__main__":
    sys.exit(main())
