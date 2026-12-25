// Headless Ghidra decompiler pass for tools/lift.py (its third fallback after asmlift and m2c).
//
// Args: JOBS OUTDIR SYMBOLS FUNCS
//   JOBS     lines "<stem> <hex address>": one function each, written to OUTDIR/<stem>.c
//            (OUTDIR/<stem>.err when Ghidra cannot decompile it)
//   SYMBOLS  lines "<hex address> <name>" (nm of tmp/rebuilt.elf): applied first, so the
//            output uses the decomp's names instead of FUN_/DAT_ ones
//   FUNCS    lines "<hex address>": every Thumb function start (the src/asm and src/c sources)
// lift.py imports roms/us.gba as a raw binary at 0x08000000 into tmp/ghidra/ with no
// auto-analysis (docs/RE/GX.gpr maps the ROM at 0x80000000); this script adds the RAM/IO blocks,
// makes the ROM read-only, marks the code Thumb and defines the functions, so a rerun on the saved project only names
// and decompiles.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.lang.Register;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolTable;

import java.io.File;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

public class DecompileFunctions extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        List<String> jobs = Files.readAllLines(Paths.get(args[0]));
        File out = new File(args[1]);
        out.mkdirs();
        setUp(Files.readAllLines(Paths.get(args[3])));
        applySymbols(Files.readAllLines(Paths.get(args[2])));
        DecompInterface di = new DecompInterface();
        di.setOptions(new DecompileOptions());
        di.toggleCCode(true);
        di.toggleSyntaxTree(false);
        di.setSimplificationStyle("decompile");
        di.openProgram(currentProgram);
        for (String line : jobs) {
            String[] p = line.trim().split("\\s+");
            if (p.length < 2) {
                continue;
            }
            Address ad = toAddr(Long.parseLong(p[1], 16));
            Function f = getFunctionAt(ad);
            if (f == null) {
                disassemble(ad);
                f = createFunction(ad, null);
            }
            String text;
            String ext = ".c";
            if (f == null) {
                text = "no function at " + ad + "\n";
                ext = ".err";
            } else {
                DecompileResults r = di.decompileFunction(f, 60, monitor);
                if (r.decompileCompleted()) {
                    text = r.getDecompiledFunction().getC();
                } else {
                    text = r.getErrorMessage() + "\n";
                    ext = ".err";
                }
            }
            Files.write(Paths.get(args[1], p[0] + ext), text.getBytes("UTF-8"));
        }
        di.dispose();
    }

    private void setUp(List<String> funcs) throws Exception {
        Memory mem = currentProgram.getMemory();
        if (mem.getBlock(toAddr(0x02000000L)) != null) {
            return;
        }
        int tx = currentProgram.startTransaction("GBA layout");
        try {
            // read-only, so the decompiler folds literal-pool words into constants and symbols
            mem.getBlock(toAddr(0x08000000L)).setWrite(false);
            long[][] blocks = {{0x02000000L, 0x40000}, {0x03000000L, 0x8000}, {0x04000000L, 0x400},
                               {0x05000000L, 0x400}, {0x06000000L, 0x18000}, {0x07000000L, 0x400}};
            String[] names = {"EWRAM", "IWRAM", "IO", "PALETTE", "VRAM", "OAM"};
            for (int i = 0; i < blocks.length; i++) {
                mem.createUninitializedBlock(names[i], toAddr(blocks[i][0]), blocks[i][1], false);
            }
            Register tmode = currentProgram.getRegister("TMode");
            currentProgram.getProgramContext().setValue(tmode, toAddr(0x080000C0L), toAddr(0x080F26ABL), BigInteger.ONE);
            for (String line : funcs) {
                if (line.isBlank()) {
                    continue;
                }
                Address ad = toAddr(Long.parseLong(line.trim(), 16));
                if (getFunctionAt(ad) == null) {
                    disassemble(ad);
                    createFunction(ad, null);
                }
            }
        } finally {
            currentProgram.endTransaction(tx, true);
        }
    }

    private void applySymbols(List<String> lines) {
        SymbolTable st = currentProgram.getSymbolTable();
        int tx = currentProgram.startTransaction("decomp names");
        try {
            for (String line : lines) {
                String[] p = line.trim().split("\\s+");
                if (p.length < 2 || p[1].startsWith(".")) {
                    continue;
                }
                Address ad = toAddr(Long.parseLong(p[0], 16));
                try {
                    Function f = getFunctionAt(ad);
                    if (f != null) {
                        f.setName(p[1], SourceType.USER_DEFINED);
                    } else {
                        Symbol s = st.createLabel(ad, p[1], SourceType.USER_DEFINED);
                        s.setPrimary();
                    }
                } catch (Exception e) {
                    // a name Ghidra rejects or an address outside the program: keep its own
                }
            }
        } finally {
            currentProgram.endTransaction(tx, true);
        }
    }
}
