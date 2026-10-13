import os


def extract_first_bits(input_file, output_file):
    """
    Reads a file and extracts the first bit of every byte,
    concatenates them, and saves to output file.
    """
    with open(input_file, 'rb') as infile, open(output_file, 'wb') as outfile:
        bits = []

        while True:
            byte = infile.read(1)
            if not byte:
                break

            # Get first bit of the byte (MSB)
            first_bit = (byte[0] >> 7) & 0x01
            bits.append(str(first_bit))

        # Only bit 15 of a BGR555 color is lost in a PNG round trip (the
        # other byte MSB is a real green bit): without any bit 15 set there
        # is nothing to correct, so no .bitcorr is written (and a missing
        # .bitcorr means no correction).
        if not any(b == '1' for b in bits[1::2]):
            outfile.close()
            os.unlink(output_file)
            print(f"No high bits set: {output_file} not needed")
            return

        # Convert bits to bytes
        bit_string = ''.join(bits)

        # Pad with zeros if not multiple of 8
        if len(bit_string) % 8 != 0:
            bit_string += '0' * (8 - len(bit_string) % 8)

        # Convert to bytes and write to file
        for i in range(0, len(bit_string), 8):
            byte = int(bit_string[i:i+8], 2)
            outfile.write(bytes([byte]))

    print(f"Processed {len(bits)} bytes, extracted {len(bits)} bits")
    print(f"Output written to {output_file}")

# Example usage
if __name__ == "__main__":
    import sys
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} input_file output_file")
        sys.exit(1)

    extract_first_bits(sys.argv[1], sys.argv[2])
