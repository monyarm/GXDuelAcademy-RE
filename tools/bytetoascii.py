#!/usr/bin/env python3
import re
import sys
from pathlib import Path

# Configuration with original escaping preserved
MIN_STRING_LENGTH = 4
ALLOWED_CHARS = set("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'.,-_!?%$\" /:;+@")
SPECIAL_COMBOS = {
    b'\xf0\x80': r'\xf0\x80',
    b'\xf0\x9d': r'\xf0\x9d',
    b'\xf0\xa4': r'\xf0\xa4',
    b'\xf0\xae': r'\xf0\xae',
    b'\xf0\256': r'\xf0\256',  # Keep original octal
    b'\xf0\235': r'\xf0\235',  # Keep original octal
    b'\xf0\363': r'\xf0\363',  # Keep original octal
    b'\xf2\xa4': r'\xf2\xa4'
}
OUTPUT_SUFFIX = ".new.s"

def is_ascii_char(byte):
    """Check if byte is an allowed ASCII character"""
    return chr(byte) in ALLOWED_CHARS if 32 <= byte <= 126 else False

def is_alphanumeric(byte):
    """Check if byte is alphanumeric"""
    c = chr(byte)
    return c.isalpha() or c.isdigit()

def has_special_combo(byte_sequence, pos):
    """Check if current position starts a special byte combination"""
    if pos + 1 >= len(byte_sequence):
        return False
    combo = bytes(byte_sequence[pos:pos+2])
    return combo in SPECIAL_COMBOS

def is_valid_string(byte_sequence):
    """Strict string validation to prevent junk strings"""
    if len(byte_sequence) < MIN_STRING_LENGTH:
        return False
    
    total_chars = 0
    special_count = 0
    capital_count = 0
    digit_count = 0
    i = 0
    
    while i < len(byte_sequence):
        if has_special_combo(byte_sequence, i):
            special_count += 1
            total_chars += 1
            i += 2
            continue
        
        byte = byte_sequence[i]
        if 32 <= byte <= 126:
            total_chars += 1
            c = chr(byte)
            if c.isdigit():
                digit_count += 1
            elif not c.isalnum():
                special_count += 1
            elif c.isupper():
                capital_count += 1
        i += 1
    
    if total_chars < MIN_STRING_LENGTH:
        return False
    
    if (digit_count == total_chars or 
        capital_count == total_chars or 
        (special_count + capital_count + digit_count) / total_chars < 0.5):
        return True
    
    return False

def find_strings_in_bytes(byte_sequence):
    """Find individual null-terminated strings"""
    strings = []
    current_str = []
    current_start = None
    
    for i, byte in enumerate(byte_sequence):
        if is_ascii_char(byte) or has_special_combo(byte_sequence, i):
            if current_start is None:
                current_start = i
            current_str.append(byte)
        elif byte == 0 and current_start is not None:
            # Found null terminator
            if len(current_str) >= MIN_STRING_LENGTH and is_valid_string(current_str):
                strings.append((current_start, i+1))  # Include null terminator in string range
            current_str = []
            current_start = None
        else:
            current_str = []
            current_start = None
    
    return strings

def write_mixed_bytes(byte_sequence, strings, outfile):
    """Write bytes ensuring null terminators are handled correctly"""
    pos = 0
    for start, end in strings:
        # Write bytes before this string (up to but not including the string)
        if start > pos:
            write_byte_directive(byte_sequence[pos:start], outfile)
        
        # Write the string as .asciz (includes the null terminator in the directive)
        string_bytes = byte_sequence[start:end-1]  # Exclude the null from the content
        escaped_str = []
        i = 0
        while i < len(string_bytes):
            if has_special_combo(string_bytes, i):
                combo = bytes(string_bytes[i:i+2])
                escaped_str.append(SPECIAL_COMBOS[combo])
                i += 2
            elif is_ascii_char(string_bytes[i]):
                c = chr(string_bytes[i])
                if c == '"':
                    escaped_str.append('\\"')
                elif c == '\\':
                    escaped_str.append('\\\\')
                else:
                    escaped_str.append(c)
                i += 1
            else:
                escaped_str.append(f'\\x{string_bytes[i]:02x}')
                i += 1
        
        outfile.write(f'    .asciz "{"".join(escaped_str)}"\n')
        pos = end  # Skip past the null terminator
    
    # Write remaining bytes (after last string)
    if pos < len(byte_sequence):
        write_byte_directive(byte_sequence[pos:], outfile)

def write_byte_directive(bytes_list, outfile):
    """Write bytes as .byte directive with exact values"""
    if not bytes_list:
        return
    for i in range(0, len(bytes_list), 16):
        chunk = bytes_list[i:i+16]
        outfile.write('    .byte ' + ', '.join(f'0x{b:02x}' for b in chunk) + '\n')

def convert_file(input_path):
    """Main conversion function with exact byte preservation"""
    output_path = input_path.with_suffix(OUTPUT_SUFFIX)
    
    with open(input_path, 'rb') as infile, open(output_path, 'w') as outfile:
        current_bytes = []
        
        for line in infile:
            line = line.decode('latin-1')  # Preserve all bytes exactly
            if label_match := re.match(r'^(L?_?080[0-9A-F]{5}):', line):
                if current_bytes:
                    strings = find_strings_in_bytes(current_bytes)
                    if strings:
                        write_mixed_bytes(current_bytes, strings, outfile)
                    else:
                        write_byte_directive(current_bytes, outfile)
                    current_bytes = []
                outfile.write(line)
                continue
            
            if '.byte' in line:
                bytes_match = re.findall(r'0x([0-9a-fA-F]{2})', line)
                if bytes_match:
                    current_bytes.extend(int(b, 16) for b in bytes_match)
                continue
            
            if current_bytes:
                strings = find_strings_in_bytes(current_bytes)
                if strings:
                    write_mixed_bytes(current_bytes, strings, outfile)
                else:
                    write_byte_directive(current_bytes, outfile)
                current_bytes = []
            outfile.write(line)
        
        if current_bytes:
            strings = find_strings_in_bytes(current_bytes)
            if strings:
                write_mixed_bytes(current_bytes, strings, outfile)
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