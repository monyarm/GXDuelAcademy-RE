#!/usr/bin/env python3
import sys

def rom_to_asm(input_rom, output_asm):
    with open(input_rom, 'rb') as f:
        rom_data = f.read()

    with open(output_asm, 'w') as f:
        # Write header section
        f.write(".section .rom\n")
        f.write(".arm\n")
        f.write(".align 4\n")
        f.write("_start:\n")

        pos = 0
        chunk_size = 256  # 256-byte chunks

        while pos < len(rom_data):
            current_chunk = rom_data[pos:pos+chunk_size]

            # Local label for this chunk
            f.write(f"L_080{pos:05X}:\n")

            # Write bytes (16 per line)
            for i in range(0, len(current_chunk), 16):
                line_bytes = current_chunk[i:i+16]
                hex_bytes = ', '.join(f'0x{b:02x}' for b in line_bytes)
                f.write(f"    .byte {hex_bytes}\n")

            pos += chunk_size

if __name__ == '__main__':
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} input.gba output.s")
        sys.exit(1)
    rom_to_asm(sys.argv[1], sys.argv[2])
