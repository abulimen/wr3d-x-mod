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

    private static void topoVisit(
            Tag t,
            SWF swf,
            Map<Integer, Tag> charIdToTag,
            Set<Tag> visited,
            Set<Tag> visiting,
            List<Tag> out) {
        if (visited.contains(t) || visiting.contains(t)) {
            return;
        }
        visiting.add(t);
        Set<Integer> needed = new LinkedHashSet<>();
        t.getNeededCharacters(needed, swf);
        for (Integer depId : needed) {
            Tag dep = charIdToTag.get(depId);
            if (dep != null && dep != t) {
                topoVisit(dep, swf, charIdToTag, visited, visiting, out);
            }
        }
        visiting.remove(t);
        visited.add(t);
        out.add(t);
    }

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

        // 4b. Reorder CharacterTags topologically so every referenced character (e.g. DefineShape 977)
        //     is defined BEFORE any DefineSprite (e.g. DefineSprite 551) that places it.
        //     Apache Flex mxmlc's SWF TagDecoder requires strict backward-only character references.
        List<Tag> origTags = new ArrayList<>();
        for (Tag t : swf.getTags()) {
            origTags.add(t);
        }
        Map<Integer, Tag> charIdToTag = new HashMap<>();
        List<Tag> headerTags = new ArrayList<>();
        List<Tag> charTags = new ArrayList<>();
        List<Tag> trailerTags = new ArrayList<>();
        for (Tag t : origTags) {
            if (t instanceof CharacterTag) {
                charIdToTag.put(((CharacterTag) t).getCharacterId(), t);
                charTags.add(t);
            } else if (t instanceof com.jpexs.decompiler.flash.tags.FileAttributesTag
                    || t instanceof com.jpexs.decompiler.flash.tags.MetadataTag
                    || t instanceof com.jpexs.decompiler.flash.tags.SetBackgroundColorTag
                    || t instanceof com.jpexs.decompiler.flash.tags.ScriptLimitsTag
                    || t instanceof com.jpexs.decompiler.flash.tags.ProductInfoTag) {
                headerTags.add(t);
            } else if (t instanceof ABCContainerTag
                    || t instanceof SymbolClassTag
                    || t instanceof com.jpexs.decompiler.flash.tags.ShowFrameTag
                    || t instanceof com.jpexs.decompiler.flash.tags.EndTag) {
                trailerTags.add(t);
            } else if (t instanceof com.jpexs.decompiler.flash.tags.base.CharacterIdTag) {
                // Keep font/text modifier tags (CSMTextSettings, DefineFontAlignZones, DefineFontName)
                charTags.add(t);
            }
            // Drop timeline-only tags (PlaceObject, RemoveObject, FrameLabel) from library SWC
        }

        // DFS topological sort of charTags by getNeededCharacters
        List<Tag> sortedCharTags = new ArrayList<>();
        Set<Tag> visited = new HashSet<>();
        Set<Tag> visiting = new HashSet<>();
        for (Tag t : charTags) {
            topoVisit(t, swf, charIdToTag, visited, visiting, sortedCharTags);
        }

        // Rebuild SWF tag list: headerTags -> sortedCharTags -> DoABC2 -> SymbolClass -> 1 ShowFrame -> EndTag
        for (Tag t : origTags) {
            swf.removeTag(t);
        }
        for (Tag t : headerTags) {
            swf.addTag(t);
        }
        for (Tag t : sortedCharTags) {
            swf.addTag(t);
        }
        for (Tag t : trailerTags) {
            if (t instanceof ABCContainerTag) {
                swf.addTag(t);
            }
        }
        for (Tag t : trailerTags) {
            if (t instanceof SymbolClassTag) {
                swf.addTag(t);
            }
        }
        swf.addTag(new com.jpexs.decompiler.flash.tags.ShowFrameTag(swf));
        swf.addTag(new com.jpexs.decompiler.flash.tags.EndTag(swf));
        swf.frameCount = 1;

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

        // 5. Export SWC using JPEXS SwfToSwcExporter (must be uncompressed FWS for Apache Flex mxmlc)
        swf.compression = com.jpexs.decompiler.flash.SWFCompression.NONE;
        if (outputSwc.getParentFile() != null) {
            outputSwc.getParentFile().mkdirs();
        }
        System.out.println("Exporting SWC to: " + outputSwc.getAbsolutePath());
        SwfToSwcExporter exporter = new SwfToSwcExporter();
        exporter.exportSwf(swf, outputSwc, false);
        stripCatalogSelfDeps(outputSwc);

        System.out.println("SWC built successfully: " + outputSwc.getAbsolutePath()
                + " (" + outputSwc.length() + " bytes)");
        System.out.println("BUILD_ASSETS_SWC_SUCCESS");
    }

    private static void stripCatalogSelfDeps(File swcFile) throws Exception {
        byte[] catalogBytes = null;
        byte[] libraryBytes = null;
        try (java.util.zip.ZipInputStream zis = new java.util.zip.ZipInputStream(new FileInputStream(swcFile))) {
            java.util.zip.ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                java.io.ByteArrayOutputStream baos = new java.io.ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int r;
                while ((r = zis.read(buf)) != -1) {
                    baos.write(buf, 0, r);
                }
                if ("catalog.xml".equals(entry.getName())) {
                    catalogBytes = baos.toByteArray();
                } else if ("library.swf".equals(entry.getName())) {
                    libraryBytes = baos.toByteArray();
                }
            }
        }
        if (catalogBytes == null || libraryBytes == null) {
            return;
        }
        javax.xml.parsers.DocumentBuilderFactory dbf = javax.xml.parsers.DocumentBuilderFactory.newInstance();
        dbf.setNamespaceAware(true);
        org.w3c.dom.Document doc = dbf.newDocumentBuilder().parse(new java.io.ByteArrayInputStream(catalogBytes));
        org.w3c.dom.NodeList scripts = doc.getElementsByTagNameNS("*", "script");
        int removed = 0;
        for (int i = 0; i < scripts.getLength(); i++) {
            org.w3c.dom.Element script = (org.w3c.dom.Element) scripts.item(i);
            Set<String> defs = new HashSet<>();
            org.w3c.dom.NodeList defNodes = script.getElementsByTagNameNS("*", "def");
            for (int j = 0; j < defNodes.getLength(); j++) {
                defs.add(((org.w3c.dom.Element) defNodes.item(j)).getAttribute("id"));
            }
            org.w3c.dom.NodeList depNodes = script.getElementsByTagNameNS("*", "dep");
            List<org.w3c.dom.Node> toRemove = new ArrayList<>();
            for (int j = 0; j < depNodes.getLength(); j++) {
                org.w3c.dom.Element dep = (org.w3c.dom.Element) depNodes.item(j);
                if (defs.contains(dep.getAttribute("id"))) {
                    toRemove.add(dep);
                }
            }
            for (org.w3c.dom.Node n : toRemove) {
                n.getParentNode().removeChild(n);
                removed++;
            }
        }
        java.io.ByteArrayOutputStream xmlOut = new java.io.ByteArrayOutputStream();
        javax.xml.transform.TransformerFactory.newInstance().newTransformer().transform(
                new javax.xml.transform.dom.DOMSource(doc),
                new javax.xml.transform.stream.StreamResult(xmlOut));
        File tmp = new File(swcFile.getAbsolutePath() + ".tmp");
        try (java.util.zip.ZipOutputStream zos = new java.util.zip.ZipOutputStream(new java.io.FileOutputStream(tmp))) {
            zos.putNextEntry(new java.util.zip.ZipEntry("catalog.xml"));
            zos.write(xmlOut.toByteArray());
            zos.closeEntry();
            zos.putNextEntry(new java.util.zip.ZipEntry("library.swf"));
            zos.write(libraryBytes);
            zos.closeEntry();
        }
        if (!tmp.renameTo(swcFile)) {
            java.nio.file.Files.move(tmp.toPath(), swcFile.toPath(), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        }
        System.out.println("Stripped " + removed + " self-dependencies from catalog.xml");
    }
}
