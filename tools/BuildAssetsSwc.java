import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.ScriptPack;
import com.jpexs.decompiler.flash.abc.types.ScriptInfo;
import com.jpexs.decompiler.flash.exporters.swf.SwfToSwcExporter;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.SymbolClassTag;
import com.jpexs.decompiler.flash.tags.Tag;
import com.jpexs.decompiler.flash.tags.base.CharacterTag;
import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Builds an assets-only SWC (Game_assets.swc) from Game (Copy).swf using JPEXS FFDec's
 * SWF/ABC model and SwfToSwcExporter.
 *
 * - Preserves all visual, audio, font, and binary shader character tags.
 * - Prunes dangling SymbolClassTag entries (e.g., Theme01..Theme45) and tag 0 (MainTimeline).
 * - Keeps all valid SymbolClass asset-binding classes plus mx.core.* (ByteArrayAsset/IFlexAsset/mx_internal).
 * - Strips Game_fla.MainTimeline, flare.* engine classes, deng.*, com.milkmangames.*,
 *   GameVer, GameInputControlName, etc. from DoABC2 so mxmlc compiles with zero class collisions.
 *
 * Usage:
 *   java -Xmx2g -cp <ffdec.jar>:<lib/*>:<classes> BuildAssetsSwc [input.swf] [output.swc]
 */
public class BuildAssetsSwc {

    private static final String DEFAULT_INPUT_SWF = "/home/x/Projects/WR3D X MOD/Game (Copy).swf";
    private static final String DEFAULT_OUTPUT_SWC = "/home/x/Projects/WR3D X MOD/wr3d-as3-repo/libs/Game_assets.swc";

    private static String toDottedClassName(ScriptPack pack) {
        String pkg = pack.getPathPackage().toRawString();
        String name = pack.getPathScriptName();
        if (pkg == null || pkg.isEmpty()) {
            return name;
        }
        return pkg + "." + name;
    }

    public static void main(String[] args) throws Exception {
        File inputSwf = new File(args.length >= 1 ? args[0] : DEFAULT_INPUT_SWF);
        File outputSwc = new File(args.length >= 2 ? args[1] : DEFAULT_OUTPUT_SWC);

        if (!inputSwf.isFile()) {
            System.err.println("ERROR: Input SWF not found: " + inputSwf.getAbsolutePath());
            System.exit(1);
        }

        System.out.println("Loading SWF: " + inputSwf.getAbsolutePath() + " (" + inputSwf.length() + " bytes)");
        SWF swf;
        try (FileInputStream fis = new FileInputStream(inputSwf)) {
            swf = new SWF(fis, false);
        }

        // 1. Collect all defined character tag IDs in the SWF
        Set<Integer> definedCharacterIds = new HashSet<>();
        Map<String, Integer> tagTypeCounts = new HashMap<>();
        for (Tag t : swf.getTags()) {
            String tagName = t.getClass().getSimpleName();
            tagTypeCounts.put(tagName, tagTypeCounts.getOrDefault(tagName, 0) + 1);
            if (t instanceof CharacterTag) {
                definedCharacterIds.add(((CharacterTag) t).getCharacterId());
            }
        }
        System.out.println("Total tags in SWF: " + swf.getTags().size()
                + ", defined CharacterTags: " + definedCharacterIds.size());

        // 2. Filter SymbolClassTag entries:
        //    - Drop tagId == 0 (document class Game_fla.MainTimeline)
        //    - Prune dangling entries whose tagId has no CharacterTag in the SWF (Theme01..Theme45)
        //    - Keep all valid asset bindings
        Set<String> validAssetClasses = new LinkedHashSet<>();
        int prunedDangling = 0;
        int prunedDocClass = 0;

        for (Tag t : swf.getTags()) {
            if (t instanceof SymbolClassTag) {
                SymbolClassTag sym = (SymbolClassTag) t;
                List<Integer> newTags = new ArrayList<>();
                List<String> newNames = new ArrayList<>();
                for (int i = 0; i < sym.tags.size(); i++) {
                    int tagId = sym.tags.get(i);
                    String className = sym.names.get(i);
                    if (tagId == 0) {
                        prunedDocClass++;
                        System.out.println("  Pruned document class binding: tag 0 -> " + className);
                        continue;
                    }
                    if (!definedCharacterIds.contains(tagId)) {
                        prunedDangling++;
                        continue;
                    }
                    newTags.add(tagId);
                    newNames.add(className);
                    validAssetClasses.add(className);
                }
                sym.tags = newTags;
                sym.names = newNames;
                sym.setModified(true);
            }
        }

        System.out.println("SymbolClass filtering complete:");
        System.out.println("  Kept valid asset bindings : " + validAssetClasses.size());
        System.out.println("  Pruned dangling bindings  : " + prunedDangling);
        System.out.println("  Pruned doc class bindings : " + prunedDocClass);

        // 3. Build keep set for ABC scripts:
        //    - All 233 valid SymbolClass asset-binding classes
        //    - mx.core.ByteArrayAsset, mx.core.IFlexAsset, mx.core.mx_internal (required by Flare3D ByteArrayAsset subclasses)
        Set<String> keepClasses = new LinkedHashSet<>(validAssetClasses);
        keepClasses.add("mx.core.ByteArrayAsset");
        keepClasses.add("mx.core.IFlexAsset");
        keepClasses.add("mx.core.mx_internal");

        // 4. Filter all ABCContainerTag (DoABC2Tag / DoABCTag) scripts
        List<ABCContainerTag> abcTags = swf.getAbcList();
        List<ABC> allAbcs = new ArrayList<>();
        for (ABCContainerTag c : abcTags) {
            allAbcs.add(c.getABC());
        }

        int totalScriptsBefore = 0;
        int totalScriptsKept = 0;
        int totalScriptsDeleted = 0;
        Set<String> keptFoundClasses = new LinkedHashSet<>();
        List<Tag> emptyAbcTagsToRemove = new ArrayList<>();

        for (ABCContainerTag container : abcTags) {
            ABC abc = container.getABC();
            totalScriptsBefore += abc.script_info.size();

            // Map scriptIndex -> list of class names defined in that script
            Map<Integer, List<String>> scriptToClasses = new HashMap<>();
            List<ScriptPack> packs = abc.getScriptPacks(null, allAbcs);
            for (ScriptPack pack : packs) {
                String dotted = toDottedClassName(pack);
                scriptToClasses.computeIfAbsent(pack.scriptIndex, k -> new ArrayList<>()).add(dotted);
            }

            int keptInThisAbc = 0;
            for (int sIdx = 0; sIdx < abc.script_info.size(); sIdx++) {
                List<String> classesInScript = scriptToClasses.getOrDefault(sIdx, new ArrayList<>());
                boolean shouldKeep = false;
                for (String cls : classesInScript) {
                    if (keepClasses.contains(cls)) {
                        shouldKeep = true;
                        keptFoundClasses.add(cls);
                    }
                }
                if (shouldKeep) {
                    // Sanity check: warn if any script mixes kept and non-kept classes
                    for (String cls : classesInScript) {
                        if (!keepClasses.contains(cls)) {
                            System.out.println("  WARNING: Script " + sIdx + " mixes kept class with non-kept: " + cls);
                        }
                    }
                    keptInThisAbc++;
                    totalScriptsKept++;
                } else {
                    ScriptInfo si = abc.script_info.get(sIdx);
                    si.delete(abc, true);
                    totalScriptsDeleted++;
                }
            }

            abc.pack();
            if (abc.script_info.isEmpty()) {
                emptyAbcTagsToRemove.add((Tag) container);
            } else {
                if (container instanceof com.jpexs.decompiler.flash.tags.DoABC2Tag) {
                    com.jpexs.decompiler.flash.tags.DoABC2Tag abc2 =
                            (com.jpexs.decompiler.flash.tags.DoABC2Tag) container;
                    if (abc2.name == null || abc2.name.isEmpty()) {
                        abc2.name = "Game_assets";
                    }
                }
                ((Tag) container).setModified(true);
            }
        }

        for (Tag emptyTag : emptyAbcTagsToRemove) {
            swf.removeTag(emptyTag);
        }

        System.out.println("ABC script filtering complete:");
        System.out.println("  Scripts before : " + totalScriptsBefore);
        System.out.println("  Scripts kept   : " + totalScriptsKept);
        System.out.println("  Scripts deleted: " + totalScriptsDeleted);
        System.out.println("  Empty ABC tags removed: " + emptyAbcTagsToRemove.size());

        // Check if any valid asset class was missing from ABC
        List<String> missingFromAbc = new ArrayList<>();
        for (String cls : validAssetClasses) {
            if (!keptFoundClasses.contains(cls)) {
                missingFromAbc.add(cls);
            }
        }
        if (!missingFromAbc.isEmpty()) {
            System.out.println("  WARNING: " + missingFromAbc.size() + " SymbolClass entries had no ABC script: " + missingFromAbc);
        }

        // 5. Export SWC using JPEXS SwfToSwcExporter
        if (outputSwc.getParentFile() != null) {
            outputSwc.getParentFile().mkdirs();
        }
        System.out.println("Exporting SWC to: " + outputSwc.getAbsolutePath());
        SwfToSwcExporter exporter = new SwfToSwcExporter();
        exporter.exportSwf(swf, outputSwc, false);

        System.out.println("SWC built successfully: " + outputSwc.getAbsolutePath()
                + " (" + outputSwc.length() + " bytes)");
        System.out.println("BUILD_ASSETS_SWC_SUCCESS");
    }
}
