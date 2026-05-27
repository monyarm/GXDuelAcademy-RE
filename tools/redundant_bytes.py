#!/usr/bin/env python3
import re
import sys
from pathlib import Path

# Configuration
MIN_REPEAT_LENGTH = 10
ALLOWED_CHARS = set("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'.,-_!?%$\" /:;+@")
SPECIAL_COMBOS = {
    b'\xf0\x80', b'\xf0\x9d', b'\xf0\xa4', b'\xf0\xae',
    b'\xf0\256', b'\xf0\235', b'\xf0\363', b'\xf2\xa4'
}
OUTPUT_SUFFIX = ".fill.s"

def is_ascii_char(byte):
    """Check if byte is an allowed ASCII character"""
    return chr(byte) in ALLOWED_CHARS if 32 <= byte <= 126 else False

def has_special_combo(byte_sequence, pos):
    """Check if current position starts a special byte combination"""
    if pos + 1 >= len(byte_sequence):
        return False
    combo = bytes(byte_sequence[pos:pos+2])
    return combo in SPECIAL_COMBOS

def find_repeats(byte_sequence):
    """Find sequences of 10+ identical bytes"""
    repeats = []
    if len(byte_sequence) < MIN_REPEAT_LENGTH:
        return repeats
    
    current_byte = None
    current_start = 0
    current_length = 0
    
    for i, byte in enumerate(byte_sequence):
        if byte == current_byte:
            current_length += 1
        else:
            if current_length >= MIN_REPEAT_LENGTH:
                repeats.append((current_start, current_start + current_length, current_byte))
            current_byte = byte
            current_start = i
            current_length = 1
    
    # Check for final sequence
    if current_length >= MIN_REPEAT_LENGTH:
        repeats.append((current_start, current_start + current_length, current_byte))
    
    return repeats

def should_preserve_first_null(byte_sequence, null_start):
    """Check if we should preserve first null byte before a sequence"""
    if null_start == 0:
        return False
    
    # Check if previous byte is string-allowed
    prev_byte = byte_sequence[null_start - 1]
    if is_ascii_char(prev_byte):
        return True
    
    # Check if previous 2 bytes are a special combo
    if null_start >= 2 and has_special_combo(byte_sequence, null_start - 2):
        return True
    
    return False

def write_mixed_bytes(byte_sequence, repeats, outfile):
    """Write bytes with repeats replaced by appropriate directives"""
    pos = 0
    for start, end, byte in repeats:
        # Write bytes before this repeat sequence
        if start > pos:
            write_byte_directive(byte_sequence[pos:start], outfile)
        
        # Handle null bytes specially
        if byte == 0:
            preserve_first = should_preserve_first_null(byte_sequence, start)
            if preserve_first:
                outfile.write('    .byte 0x00\n')
                start += 1
                length = end - start
                if length > 0:
                    outfile.write(f'    .space {length}\n')
            else:
                outfile.write(f'    .space {end - start}\n')
        else:
            outfile.write(f'    .fill {end - start}, 1, 0x{byte:02x}\n')
        
        pos = end
    
    # Write remaining bytes
    if pos < len(byte_sequence):
        write_byte_directive(byte_sequence[pos:], outfile)

def write_byte_directive(bytes_list, outfile):
    """Write bytes as .byte directive"""
    if not bytes_list:
        return
    for i in range(0, len(bytes_list), 16):
        chunk = bytes_list[i:i+16]
        outfile.write('    .byte ' + ', '.join(f'0x{b:02x}' for b in chunk) + '\n')

def convert_file(input_path):
    """Main conversion function"""
    output_path = input_path.with_suffix(OUTPUT_SUFFIX)
    
    with open(input_path, 'rb') as infile, open(output_path, 'w') as outfile:
        current_bytes = []
        
        for line in infile:
            line = line.decode('latin-1')  # Preserve all bytes exactly
            
            # Handle labels - preserve them
            if label_match := re.match(r'^(L?_?080[0-9A-F]{5}):', line):
                if current_bytes:
                    repeats = find_repeats(current_bytes)
                    if repeats:
                        write_mixed_bytes(current_bytes, repeats, outfile)
                    else:
                        write_byte_directive(current_bytes, outfile)
                    current_bytes = []
                outfile.write(line)
                continue
            
            # Handle .byte directives
            if '.byte' in line:
                bytes_match = re.findall(r'0x([0-9a-fA-F]{2})', line)
                if bytes_match:
                    current_bytes.extend(int(b, 16) for b in bytes_match)
                continue
            
            # Handle other lines
            if current_bytes:
                repeats = find_repeats(current_bytes)
                if repeats:
                    write_mixed_bytes(current_bytes, repeats, outfile)
                else:
                    write_byte_directive(current_bytes, outfile)
                current_bytes = []
            outfile.write(line)
        
        # Final flush of any remaining bytes
        if current_bytes:
            repeats = find_repeats(current_bytes)
            if repeats:
                write_mixed_bytes(current_bytes, repeats, outfile)
            else:
                write_byte_directive(current_bytes, outfile)

def main():
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} input_file.s")
        sys.exit(1)
    
    input_path = Path(sys.argv[1])
    if not input_path.exists():
        print(f"Error: File {input_path} not found")
        sys.exit(1)
    
    convert_file(input_path)
    print(f"Converted file saved as {input_path.with_suffix(OUTPUT_SUFFIX)}")

if __name__ == "__main__":
    main()