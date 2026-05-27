import json
import os
import struct

with open("src/data/card.json", 'rb') as f:
    # mk directory in data/bin with same name as the file
    path = os.path.dirname(os.path.abspath(__file__))
    os.makedirs(os.path.join(path, "..", "src", 'data', 'bin', 'card'), exist_ok=True)

    data = json.load(f)

    #loop through object properties in json file, create dir with same name as the property name.
    for key, value in data.items():
        # create directory with same name as the key
        os.makedirs(os.path.join(path, "..", "src", 'data', 'bin', 'card', key), exist_ok=True)

        # value is itself an object, loop through its properties, creating a file for each property with the same name as the property name, and it's value as the content
        for k, v in value.items():
            # create file with same name as the key
            with open(os.path.join(path, "..", "src", 'data', 'bin', 'card', key, k + ".bin"), 'wb') as f:
                # write the value to the file
                if isinstance(v, str):
                    f.write(v.encode('ascii')+b'\x00')
                else:
                    raise ValueError(f"Unsupported type: {type(v)}")