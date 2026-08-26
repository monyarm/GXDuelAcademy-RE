#!/usr/bin/env python3
import re
import sys
import ast

def fix_sjis_file(filepath):
    with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
        lines = f.readlines()

    changed = False
    new_lines = []
    
    # Matches prefix, .sjis directive, string content (handling escaped quotes), and trailing text/comments
    sjis_re = re.compile(r'(.*)\.sjis\s+"((?:[^"\\]|\\.)*)"(.*)')

    for line_num, line in enumerate(lines, 1):
        match = sjis_re.match(line)
        if match:
            prefix = match.group(1)
            str_content = match.group(2)
            suffix = match.group(3)
            
            try:
                # Safely evaluate the string as bytes to catch raw characters or \xXX escapes
                byte_data = ast.literal_eval(f'b"{str_content}"')
                
                # If all bytes fit within standard 7-bit ASCII, downgrade to .asciz
                if all(b < 0x80 for b in byte_data):
                    # Reconstruct using the exact original string content, just changing the directive
                    new_line = f'{prefix}.asciz "{str_content}"{suffix}\n'
                    new_lines.append(new_line)
                    changed = True
                    print(f"[Line {line_num}] Converted .sjis -> .asciz: \"{str_content}\"")
                    continue
            except Exception:
                # If parsing fails for an unusual syntax reason, skip and leave it alone
                pass
        
        new_lines.append(line)

    if changed:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.writelines(new_lines)
        print(f"\nSuccessfully updated {filepath}")
    else:
        print("No unnecessary .sjis directives found.")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 fix_sjis.py <assembly_file.s>")
        sys.exit(1)
    fix_sjis_file(sys.argv[1])
