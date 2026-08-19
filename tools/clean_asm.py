#!/usr/bin/env python3
import sys
import argparse
import re

# Directives that qualify for absorption
DATA_DIRECTIVES = {'.byte', '.short', '.hword', '.word', '.long', '.space', '.fill', '.incbin', '.align'}

def get_line_bytes(line):
    clean = line.strip()
    if not clean or clean.startswith(('@', '/*', '*', '#')): return 0
    
    parts = clean.replace('\t', ' ').split()
    cmd = parts[0].lower()
    
    if cmd == '.byte':
        return len([x for x in clean.split('.byte')[1].split('@')[0].split(',') if x.strip()])
    elif cmd in ('.short', '.hword'):
        return len([x for x in clean.split(cmd)[1].split('@')[0].split(',') if x.strip()]) * 2
    elif cmd in ('.word', '.long'):
        return len([x for x in clean.split(cmd)[1].split('@')[0].split(',') if x.strip()]) * 4
    elif cmd in ('.space', '.fill'):
        try: return int(parts[1].split(',')[0], 0)
        except: return 0
    elif cmd == '.incbin':
        try: return int(parts[3].split(',')[0], 0)
        except: return 0
    return 0

def is_absorbable(line):
    clean = line.strip()
    # Absorb any line that is data, a comment, or an existing label
    if not clean or clean.startswith(('@', '/*', '*', '#')): return True
    if re.match(r'L_([0-9a-fA-F]+):', clean): return True
    return clean.split()[0].lower() in DATA_DIRECTIVES

def process_asm(input_path, output_path, rom_name):
    with open(input_path, 'r') as f:
        lines = f.readlines()

    output = []
    i = 0
    while i < len(lines):
        if is_absorbable(lines[i]):
            # 1. Collect all contiguous absorbable lines
            chunk = []
            while i < len(lines) and is_absorbable(lines[i]):
                chunk.append(lines[i])
                i += 1
            
            # 2. Find the FIRST label in this chunk to determine the relative address
            # The start of our data is (Label Address) - (Bytes before that label)
            anchor_idx = -1
            anchor_addr = 0
            for idx, line in enumerate(chunk):
                match = re.match(r'L_([0-9a-fA-F]+):', line.strip())
                if match:
                    anchor_idx = idx
                    anchor_addr = int(match.group(1), 16) & 0xFFFFFF
                    break
            
            # If no label is in the chunk, we cannot determine the address, write raw
            if anchor_idx == -1:
                output.extend(chunk)
                continue

            # 3. Calculate start address and total size
            bytes_before = sum(get_line_bytes(chunk[idx]) for idx in range(anchor_idx))
            start_addr = anchor_addr - bytes_before
            total_size = sum(get_line_bytes(l) for l in chunk)
            
            # 4. Emit the single new label and the .incbin
            output.append(f"L_08{start_addr:06X}:\n")
            output.append(f'    .incbin "{rom_name}", 0x{start_addr:06X}, {total_size}\n\n')
        else:
            # Not data, write as-is (Code, .asciz, etc.)
            output.append(lines[i])
            i += 1

    with open(output_path, 'w') as f:
        f.writelines(output)

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("input_asm")
    parser.add_argument("output_asm")
    parser.add_argument("--rom", default="original.gba")
    args = parser.parse_args()
    process_asm(args.input_asm, args.output_asm, args.rom)
