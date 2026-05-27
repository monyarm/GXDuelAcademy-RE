#!/usr/bin/env python3
import re
import sys
from collections import Counter

# Common filename extensions to allow
FILENAME_EXTENSIONS = {'.c','.h'}

def is_filename(s):
    """Check if string appears to be a filename"""
    return any(s.lower().endswith(ext) for ext in FILENAME_EXTENSIONS)

def is_valid_capitalization(s):
    """Check capitalization rules with filename exception"""
    if is_filename(s):
        return True  # Bypass capitalization rules for filenames
    
    if not s:
        return False
    
    # First character must be capital letter, digit, or symbol
    if s[0] not in VALID_STARTS:
        return False
    
    # Subsequent characters must be lowercase, digit, or symbol
    for c in s[1:]:
        if c.isupper():
            return False
        if c not in ALLOWED_CHARS:
            return False
    
    return True

def is_valid_string(s, min_length=4):
    """Check if string meets all requirements"""
    if len(s) < min_length:
        return False
    if not any(c.isalpha() for c in s):
        return False
    
    # Check character composition
    char_counts = Counter(s)
    most_common = char_counts.most_common(1)[0]
    if most_common[1] > len(s) / 2:
        return False
        
    # Check capitalization rules (with filename exception)
    if not is_valid_capitalization(s):
        return False
        
    return all(c in ALLOWED_CHARS for c in s)

def find_strings(asm_file):
    """Find all valid ASCII strings in assembly file"""
    with open(asm_file, 'r') as f:
        content = f.read()

    # Extract all byte data with labels and positions
    byte_data = []
    current_label = None
    pos_in_label = 0
    
    for line in content.split('\n'):
        # Check for label
        label_match = re.match(r'^(L_08[0-9A-F]{6}):', line)
        if label_match:
            current_label = label_match.group(1)
            pos_in_label = 0
            continue
        
        # Check for byte directive
        if current_label and '.byte' in line:
            bytes_match = re.findall(r'0x([0-9a-fA-F]{2})', line)
            if bytes_match:
                for byte_str in bytes_match:
                    byte = int(byte_str, 16)
                    byte_data.append((current_label, pos_in_label, byte))
                    pos_in_label += 1

    # Find strings in byte data
    strings = []
    current_str = ""
    start_label = None
    start_pos = 0
    
    for i, (label, pos, byte) in enumerate(byte_data):
        char = chr(byte) if byte != 0 else '\0'
        
        if byte == 0:  # Null terminator
            if is_valid_string(current_str):
                strings.append((f"{start_label}+{start_pos}", current_str, len(current_str)+1))
            current_str = ""
        elif char in ALLOWED_CHARS:
            if not current_str:
                if char in VALID_STARTS or is_filename(char + "".join(chr(b[2]) for b in byte_data[i:i+10] if b[2] != 0)):
                    current_str = char
                    start_label = label
                    start_pos = pos
            else:
                current_str += char
        else:
            if current_str:
                # Look ahead for null terminator
                has_null = any(b[2] == 0 for b in byte_data[i:i+100])
                if is_valid_string(current_str) and has_null:
                    strings.append((f"{start_label}+{start_pos}", current_str, len(current_str)))
            current_str = ""
    
    return strings

# Character sets
ALLOWED_CHARS = set(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    "abcdefghijklmnopqrstuvwxyz"
    "0123456789"
    "'.,-_!?\" "
)

VALID_STARTS = set(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    "0123456789"
    "'.,-_!?\""
)

def main():
    if len(sys.argv) != 2:
        print("Usage: python3 find_strings.py assembly_file.s")
        return

    strings = find_strings(sys.argv[1])
    
    if not strings:
        print("No valid strings found")
        return
    
    print("\nValid strings found:")
    print("-" * 60)
    print("{:<18} | {:<6} | {}".format("Location", "Length", "String"))
    print("-" * 60)
    
    for loc, string, length in strings:
        print(f"{loc:<18} | {length:<6} | {string}")

if __name__ == "__main__":
    main()
