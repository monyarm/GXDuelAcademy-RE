import re
import os
import sys
from pathlib import Path


def extractbin(assembly_content, extension, output_dir):
    # Pattern to match label and byte data
    pattern = re.compile(
        r"^(\w+):\s*\.byte\s*((?:0x[0-9a-fA-F]{2},\s*)*0x[0-9a-fA-F]{2}(?:\s*\.byte\s*(?:0x[0-9a-fA-F]{2},\s*)*0x[0-9a-fA-F]{2})*)",
        re.MULTILINE,
    )

    # Create output directory if it doesn't exist
    Path(output_dir).mkdir(parents=True, exist_ok=True)

    palettes_extracted = 0

    for match in pattern.finditer(assembly_content):
        label = match.group(1)
        byte_data = match.group(2)

        # Extract all hex values (handles both comma-separated and whitespace-separated)
        hex_values = re.findall(r"0x[0-9a-fA-F]{2}", byte_data)

        # Convert to integers
        try:
            byte_values = [int(x, 16) for x in hex_values]
        except ValueError as e:
            print(f"Error processing {label}: {e}")
            continue

        # Write to file
        output_path = os.path.join(output_dir, f"{label}.{extension}")
        with open(output_path, "wb") as f:
            f.write(bytes(byte_values))

        print(f"Extracted {label} ({len(byte_values)} bytes) to {output_path}")
        palettes_extracted += 1

    return palettes_extracted


if __name__ == "__main__":
    if len(sys.argv) != 4:
        print("Usage: python extractbin.py <input_file.s> extension <output_directory>")
        sys.exit(1)

    input_file = sys.argv[1]
    extension = sys.argv[2]
    output_dir = sys.argv[3]

    with open(input_file, "r") as f:
        content = f.read()

    count = extractbin(content, extension, output_dir)
    print(f"\nSuccessfully extracted {count} files to {output_dir}")
