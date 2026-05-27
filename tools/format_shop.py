import json
import os
import re


def unescape(s):
    def replace_hex_match(match):
        # Convert the matched hex string to its corresponding character
        return bytes.fromhex(match.group(1)).decode("latin-1")

    def replace_octal_match(match):
        # Convert the matched octal string to its corresponding character
        return chr(int(match.group(1), 8))

    # This pattern matches \\x followed by exactly 2 hex digits
    return re.sub(
        r"\\x([0-9a-fA-F]{2})",
        replace_hex_match,
        re.sub(
            r"\\([0-3][0-7]{1,2})",
            replace_octal_match,
            s.encode("latin-1").decode("unicode_escape"),
        ),
    )


with open("src/data/shop.json", "rb") as f:
    # mk directory in data/bin with same name as the file
    path = os.path.dirname(os.path.abspath(__file__))

    data = json.load(f)

    f = open(
        (os.path.join(path, "..", "src", "data", "bin", "shop_items") + ".bin"), "wb"
    )
    binary = b""
    for value in data:
        name = unescape(value["name"]).encode("charmap") + b"\x00"
        binary += name
        binary += (
            b"\x00".join([unescape(s).encode("charmap") for s in value["descriptions"]])
            + b"\x00"
        )
    f.write(binary)
