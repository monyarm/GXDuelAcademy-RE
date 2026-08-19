#!/usr/bin/env python3
import sys
import os
def escape_string_for_asm(s):
    """
    Converts special characters into an assembly-safe literal string format.
    Supports input containing literal bytes in \\xHH format.
    """
    escape_map = {
        '"': '\\"',
    }
    
    escaped = ""
    i = 0
    while i < len(s):
        # Check for literal \xHH format in input
        if i + 3 < len(s) and s[i:i+2] == '\\x':
            try:
                hex_digits = s[i+2:i+4]
                int(hex_digits, 16)  # Validate hex
                escaped += s[i:i+4]  # Keep as-is
                i += 4
                continue
            except ValueError:
                pass
        
        char = s[i]
        if char in escape_map:
            escaped += escape_map[char]
        elif ord(char) < 32 or ord(char) > 126:
            escaped += f"\\x{ord(char):02x}"
        else:
            escaped += char
        i += 1
    
    return escaped

def main():
    if len(sys.argv) < 3:
        print("Usage: python3 c_snippet.py <input.c> <output.c.s>")
        sys.exit(1)

    input_file = os.path.normpath(sys.argv[1])
    output_file = os.path.normpath(sys.argv[2])

    project_relative_path = input_file.replace("src/asm/original_code", "").lstrip(os.sep)

    output_parts = [f'.asciz "{project_relative_path}"; .balign 4']

    with open(input_file, "r", encoding="utf-8", errors="ignore") as f:
        lines = f.read().splitlines()

    for line in lines:
        escaped_line = escape_string_for_asm(line)
        output_parts.append(f'.asciz "{escaped_line}"; .balign 2')

    with open(output_file, "w", encoding="utf-8") as out_f:
        out_f.write("\n".join(output_parts) + "\n")

if __name__ == "__main__":
    main()
