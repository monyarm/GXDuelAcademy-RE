#!/usr/bin/env python3
import re
import sys
import argparse
import difflib

class Token: pass

class Val(Token):
    def __init__(self, b, anchor_id=0, is_ascii=False):
        self.b = b
        self.anchor = anchor_id
        self.is_ascii = is_ascii

class Label(Token):
    def __init__(self, original_line, anchor_id=0):
        self.line = original_line
        self.anchor = anchor_id

def strip_comments(line):
    """Safely strips GNU AS comments (@ or /*) without breaking strings."""
    in_quote = False
    escape = False
    for i, c in enumerate(line):
        if escape:
            escape = False
            continue
        if c == '\\':
            escape = True
            continue
        if c == '"':
            in_quote = not in_quote
            continue
        if not in_quote:
            if c == '@':
                return line[:i].strip()
            if line[i:i+2] == '/*':
                return line[:i].strip()
    return line.strip()

def format_str(chars):
    res = ""
    for b in chars:
        if b == 0x09: res += "\\t"
        elif b == 0x0A: res += "\\n"
        elif b == 0x0D: res += "\\r"
        elif b == 0x22: res += '\\"'
        elif b == 0x5C: res += "\\\\"
        elif 0x20 <= b <= 0x7E: res += chr(b)
        else: res += f"\\x{b:02x}"
    return res

def custom_sjis_decode(byte_list):
    res = ""
    i = 0
    while i < len(byte_list):
        b = byte_list[i]
        # Valid Shift-JIS Lead Bytes
        if (0x81 <= b <= 0x9F) or (0xE0 <= b <= 0xFC):
            if i + 1 < len(byte_list):
                b2 = byte_list[i+1]
                # Valid Shift-JIS Trail Bytes
                if (0x40 <= b2 <= 0x7E) or (0x80 <= b2 <= 0xFC):
                    try:
                        char = bytes([b, b2]).decode('shift_jis')
                        res += char
                        i += 2
                        continue
                    except UnicodeDecodeError:
                        pass
        
        # ASCII / Escapes
        if 0x20 <= b <= 0x7E:
            if b == 0x22: res += '\\"'
            elif b == 0x5C: res += '\\\\'
            else: res += chr(b)
            i += 1
        elif b == 0x09: res += "\\t"; i += 1
        elif b == 0x0A: res += "\\n"; i += 1
        elif b == 0x0D: res += "\\r"; i += 1
        else:
            res += f"\\x{b:02x}"
            i += 1
    return res

def unescape_to_bytes(s, is_sjis):
    """Safely converts a string from the text file into raw bytes."""
    res = bytearray()
    i = 0
    while i < len(s):
        if s[i] == '\\':
            i += 1
            if i >= len(s): 
                res.append(ord('\\'))
                break
            c = s[i]
            if c == 'x':
                if i + 2 < len(s):
                    hex_str = s[i+1:i+3]
                    try:
                        res.append(int(hex_str, 16))
                        i += 3
                        continue
                    except ValueError:
                        pass
            elif c == 'n': res.append(0x0A); i += 1; continue
            elif c == 'r': res.append(0x0D); i += 1; continue
            elif c == 't': res.append(0x09); i += 1; continue
            elif c == '\\': res.append(0x5C); i += 1; continue
            elif c == '"': res.append(0x22); i += 1; continue
            elif c == '0': res.append(0x00); i += 1; continue
            
            # If it's an unrecognized escape, treat the char as literal
            try:
                res.extend(s[i].encode('shift_jis' if is_sjis else 'utf-8', errors='replace'))
            except UnicodeEncodeError:
                res.extend(s[i].encode('utf-8', errors='replace'))
            i += 1
        else:
            char = s[i]
            try:
                res.extend(char.encode('shift_jis' if is_sjis else 'utf-8', errors='replace'))
            except UnicodeEncodeError:
                res.extend(char.encode('utf-8', errors='replace')) # Safe fallback
            i += 1
    return list(res)

def is_cluster_compatible(line):
    clean = strip_comments(line)
    if not clean: return False
    if clean.endswith(':'): return True
    if clean.startswith('.asciz') or clean.startswith('.ascii') or clean.startswith('.sjis'): return True
    if clean.startswith('.include'): return True
    if clean.startswith('.byte'):
        data_part = clean.split('.byte')[1]
        for x in data_part.split(','):
            x = x.strip()
            if not x: continue
            try:
                int(x, 0)
            except ValueError:
                return False 
        return True
    return False

def tokenize(cluster_lines):
    tokens = []
    anchor_id = 0
    for line in cluster_lines:
        clean = strip_comments(line)
        if not clean: continue
        
        if clean.endswith(':'):
            tokens.append(Label(line))
        elif clean.startswith('.include'):
            anchor_id += 1
            tokens.append(Label(line, anchor_id=anchor_id))
        elif clean.startswith('.asciz') or clean.startswith('.sjis'):
            is_sjis = clean.startswith('.sjis')
            anchor_id += 1
            match = re.search(r'\.(?:asciz|sjis)\s+"(.*)"', clean)
            if match:
                decoded = unescape_to_bytes(match.group(1), is_sjis)
                for b in decoded: tokens.append(Val(b, anchor_id, False))
            tokens.append(Val(0, anchor_id, False))
        elif clean.startswith('.ascii'):
            anchor_id += 1
            match = re.search(r'\.ascii\s+"(.*)"', clean)
            if match:
                decoded = unescape_to_bytes(match.group(1), False)
                for b in decoded: tokens.append(Val(b, anchor_id, True))
        elif clean.startswith('.byte'):
            data = clean.split('.byte')[1]
            for x in data.split(','):
                x = x.strip()
                if x: 
                    tokens.append(Val(int(x, 0), 0, False)) 
    return tokens

def match_char(tokens, idx, use_sjis, ignore_rules):
    if not isinstance(tokens[idx], Val): return 0
    b = tokens[idx].b
    if b == 0: return 0
    
    if ignore_rules: return 1
    
    # Standard ASCII
    if b in (0x09, 0x0A, 0x0D) or (0x20 <= b <= 0x7E): return 1
    
    # Strict Multibyte: F0 followed by >= 0x80
    if b == 0xF0:
        if idx + 1 < len(tokens) and isinstance(tokens[idx+1], Val) and tokens[idx+1].b >= 0x80:
            return 2
            
    # Strict Multibyte: F2 A4
    if b == 0xF2:
        if idx + 1 < len(tokens) and isinstance(tokens[idx+1], Val) and tokens[idx+1].b == 0xA4:
            return 2
            
    # Strict SJIS Lead/Trail Bytes
    if use_sjis and ((0x81 <= b <= 0x9F) or (0xE0 <= b <= 0xFC)):
        if idx + 1 < len(tokens) and isinstance(tokens[idx+1], Val):
            b2 = tokens[idx+1].b
            if (0x40 <= b2 <= 0x7E) or (0x80 <= b2 <= 0xFC):
                return 2
                
    return 0

def has_valid_length_and_letters(tokens, start, end, min_len, min_sjis_len, use_sjis):
    byte_list = []
    for i in range(start, end + 1):
        if isinstance(tokens[i], Val):
            byte_list.append(tokens[i].b)
            
    # Drop trailing null terminator from string length calculations
    if byte_list and byte_list[-1] == 0:
        byte_list.pop()
        
    has_ext = any(b >= 0x80 for b in byte_list)
    
    if use_sjis and has_ext:
        # Count visible multi-byte/ASCII characters, not raw bytes
        char_count = 0
        i = 0
        while i < len(byte_list):
            b = byte_list[i]
            if (0x81 <= b <= 0x9F) or (0xE0 <= b <= 0xFC):
                if i + 1 < len(byte_list):
                    b2 = byte_list[i+1]
                    if (0x40 <= b2 <= 0x7E) or (0x80 <= b2 <= 0xFC):
                        char_count += 1
                        i += 2
                        continue
            char_count += 1
            i += 1
        return char_count >= min_sjis_len
    else:
        # Standard ASCII verification path
        alpha_count = sum(1 for b in byte_list if (0x41 <= b <= 0x5A) or (0x61 <= b <= 0x7A))
        total_len = len(byte_list)
        
        # Scale required alpha counts smoothly if user asks for tiny strings
        required_alphas = 2 if min_len >= 4 else (1 if min_len >= 2 else 0)
        return total_len >= min_len and alpha_count >= required_alphas

def find_runs(tokens, use_sjis, ignore_rules, min_len, min_sjis_len):
    runs = []
    i = 0
    while i < len(tokens):
        t = tokens[i]
        if isinstance(t, Val) and t.anchor and t.b == 0:
            runs.append({'start': i, 'end': i, 'has_anchor': True, 'is_empty': True})
            i += 1
            continue

        match_len = match_char(tokens, i, use_sjis, ignore_rules)
        if match_len > 0:
            start = i
            has_anchor = any(getattr(tokens[k], 'anchor', 0) > 0 for k in range(i, i + match_len))
            char_bytes = match_len
            j = i + match_len
            valid_term = False

            while j < len(tokens):
                nt = tokens[j]
                if isinstance(nt, Val):
                    if nt.b == 0:
                        has_anchor = has_anchor or (nt.anchor > 0)
                        valid_term = True
                        j += 1
                        break

                    m_len = match_char(tokens, j, use_sjis, ignore_rules)
                    if m_len > 0:
                        for k in range(j, j + m_len):
                            has_anchor = has_anchor or (getattr(tokens[k], 'anchor', 0) > 0)
                        char_bytes += m_len
                        j += m_len
                    else:
                        break 
                elif isinstance(nt, Label):
                    j += 1
                else:
                    break

            if valid_term:
                is_valid = has_anchor
                if ignore_rules:
                    is_valid = True
                if not is_valid:
                    is_valid = has_valid_length_and_letters(tokens, start, j - 1, min_len, min_sjis_len, use_sjis)
                
                if is_valid:
                    runs.append({'start': start, 'end': j - 1, 'has_anchor': has_anchor, 'is_empty': False})
                    i = j
                    continue
            i += 1
        else:
            i += 1
    return runs

def find_islands(tokens, runs, keep_unanchored=False):
    islands = []
    if not runs: return islands
    curr = [runs[0]]
    for r in runs[1:]:
        prev = curr[-1]
        gap_valid = True
        for k in range(prev['end'] + 1, r['start']):
            if isinstance(tokens[k], Val) and tokens[k].b == 0: continue
            elif isinstance(tokens[k], Label): continue
            else:
                gap_valid = False
                break
        if gap_valid: curr.append(r)
        else:
            islands.append(curr)
            curr = [r]
    if curr: islands.append(curr)
    
    if keep_unanchored:
        return islands
        
    return [isl for isl in islands if any(r['has_anchor'] for r in isl)]

def is_run_modified(r, tokens):
    if r['is_empty']:
        return not getattr(tokens[r['start']], 'anchor', 0)
    for idx in range(r['start'], r['end'] + 1):
        if isinstance(tokens[idx], Val) and not getattr(tokens[idx], 'anchor', 0):
            return True
    return False

def is_island_modified(island, tokens):
    return any(is_run_modified(r, tokens) for r in island)

def apply_chunk(chunk, tokens):
    for r in chunk:
        if r['is_empty']:
            if not getattr(tokens[r['start']], 'anchor', 0):
                tokens[r['start']].action = 'asciz_empty'
        else:
            for idx in range(r['start'], r['end']):
                t = tokens[idx]
                if isinstance(t, Val) and not getattr(t, 'anchor', 0):
                    t.action = 'char'
                elif isinstance(t, Label):
                    t.action = 'remove'
            end_t = tokens[r['end']]
            if isinstance(end_t, Val) and not getattr(end_t, 'anchor', 0):
                end_t.action = 'null_term'

    for i in range(len(chunk) - 1):
        prev = chunk[i]
        nxt = chunk[i+1]
        for k in range(prev['end'] + 1, nxt['start']):
            if isinstance(tokens[k], Label):
                tokens[k].action = 'remove'

def revert_chunk(chunk, tokens):
    start_idx = chunk[0]['start']
    end_idx = chunk[-1]['end']
    for i in range(start_idx, end_idx + 1):
        t = tokens[i]
        if isinstance(t, Val) and getattr(t, 'anchor', 0) > 0:
            continue
        if hasattr(t, 'action'):
            delattr(t, 'action')

def restore_anchors(tokens):
    i = 0
    while i < len(tokens):
        t = tokens[i]
        if getattr(t, 'action', None) is None and isinstance(t, Val) and t.anchor:
            aid = t.anchor
            is_ascii = t.is_ascii
            start = i
            while i < len(tokens) and isinstance(tokens[i], Val) and tokens[i].anchor == aid:
                i += 1
            end = i - 1
            for k in range(start, end + 1):
                tokens[k].action = 'char'
            if not is_ascii:
                tokens[end].action = 'null_term'
            else:
                tokens[end].action = 'ascii_end'
        else:
            i += 1

def generate_output(tokens, use_sjis):
    output = []
    pending_bytes = []
    
    def flush_pending():
        if pending_bytes:
            for idx in range(0, len(pending_bytes), 16):
                chunk = pending_bytes[idx:idx+16]
                output.append(f"    .byte {', '.join(f'0x{b:02x}' for b in chunk)}\n")
            pending_bytes.clear()

    chars = []

    for t in tokens:
        action = getattr(t, 'action', None)

        if action == 'remove':
            continue

        if action == 'char':
            flush_pending()
            chars.append(t.b)
        elif action == 'null_term' or action == 'ascii_end':
            flush_pending()
            
            if action == 'null_term':
                if use_sjis and any(b >= 0x80 for b in chars):
                    decoded = custom_sjis_decode(chars)
                    output.append(f'    .sjis "{decoded}"\n')
                else:
                    output.append(f'    .asciz "{format_str(chars)}"\n')
            else:
                output.append(f'    .ascii "{format_str(chars)}"\n')
            chars = []
        elif action == 'asciz_empty':
            flush_pending()
            output.append('    .asciz ""\n')
        elif isinstance(t, Label):
            flush_pending()
            output.append(t.line)
        else:
            pending_bytes.append(t.b)

    flush_pending()
    return output

class AssemblyEditor:
    def __init__(self, filepath, start_line, batch_size, use_sjis, ignore_rules, no_anchors, min_len, min_sjis_len):
        self.filepath = filepath
        self.start_line = start_line
        self.batch_size = batch_size
        self.use_sjis = use_sjis
        self.ignore_rules = ignore_rules
        self.no_anchors = no_anchors
        self.min_len = min_len
        self.min_sjis_len = min_sjis_len
        
        with open(filepath, 'r', encoding='utf-8') as f:
            self.lines = f.readlines()
        self.idx = start_line - 1
        self.has_changes = False

    def save_file(self):
        with open(self.filepath, 'w', encoding='utf-8') as f:
            f.writelines(self.lines)

    def exit_and_save(self):
        if self.has_changes:
            print("\nSaving changes to disk... Please wait.")
            self.save_file()
            print("\033[32mProgress saved successfully.\033[0m")
        else:
            print("\nExited. No changes made.")
        sys.exit(0)

    def print_diff(self, original, proposed):
        diff = list(difflib.unified_diff(original, proposed, n=2, lineterm=''))
        if len(diff) <= 2: return False
        
        print("\n\033[35m--- DIFF ---\033[0m")
        for d_line in diff[2:]:
            d_line = d_line.rstrip('\n') 
            if d_line.startswith('-'):
                print(f"\033[31m{d_line}\033[0m")
            elif d_line.startswith('+'):
                print(f"\033[32m{d_line}\033[0m")
            elif d_line.startswith('@@'):
                print(f"\033[36m{d_line}\033[0m")
            else:
                print(d_line)
        return True

    def run(self):
        try:
            while self.idx < len(self.lines):
                line = self.lines[self.idx]
                
                if is_cluster_compatible(line):
                    fwd = self.idx
                    while fwd < len(self.lines) and is_cluster_compatible(self.lines[fwd]):
                        fwd += 1
                    
                    cluster = self.lines[self.idx:fwd]
                    tokens = tokenize(cluster)

                    has_anchor = any(getattr(t, 'anchor', 0) > 0 for t in tokens)
                    if not has_anchor and not self.no_anchors:
                        self.idx = fwd
                        continue

                    runs = find_runs(tokens, self.use_sjis, self.ignore_rules, self.min_len, self.min_sjis_len)
                    
                    keep_unanchored = self.no_anchors or any('.include' in l for l in cluster)
                    islands = find_islands(tokens, runs, keep_unanchored)
                    
                    chunks = []
                    for island in islands:
                        modified_runs = [r for r in island if is_run_modified(r, tokens)]
                        if not modified_runs:
                            continue
                        for i in range(0, len(modified_runs), self.batch_size):
                            chunks.append(modified_runs[i:i + self.batch_size])

                    any_applied = False
                    restore_anchors(tokens)
                    
                    try:
                        for chunk in chunks:
                            context_before = self.lines[max(0, self.idx - 2) : self.idx]
                            context_after = self.lines[fwd : min(fwd + 2, len(self.lines))]
                            
                            original_lines = generate_output(tokens, self.use_sjis)
                            
                            apply_chunk(chunk, tokens)
                            proposed_lines = generate_output(tokens, self.use_sjis)
                            
                            diff_orig = context_before + original_lines + context_after
                            diff_prop = context_before + proposed_lines + context_after
                            
                            if diff_orig == diff_prop:
                                continue
                                
                            if self.print_diff(diff_orig, diff_prop):
                                prop_strs = []
                                for r in chunk:
                                    if r['is_empty']: 
                                        prop_strs.append('""')
                                    else:
                                        chars = [tokens[x].b for x in range(r['start'], r['end']) if isinstance(tokens[x], Val)]
                                        if self.use_sjis and any(b >= 0x80 for b in chars):
                                            prop_strs.append(f'"{custom_sjis_decode(chars)}"')
                                        else:
                                            prop_strs.append(f'"{format_str(chars)}"')
                                
                                print(f"\033[36m[Batch of {len(prop_strs)} string(s)]\033[0m: " + ", ".join(prop_strs))
                                
                                try:
                                    ans = input("Apply? (y/n): ").strip().lower()
                                except EOFError:
                                    ans = 'n'
                                    
                                if ans == 'y':
                                    any_applied = True
                                else:
                                    revert_chunk(chunk, tokens)
                                    
                    except KeyboardInterrupt:
                        print("\nInterrupted during cluster processing.")
                        if any_applied:
                            final_output = generate_output(tokens, self.use_sjis)
                            final_output = [l if l.endswith('\n') else l + '\n' for l in final_output]
                            self.lines[self.idx:fwd] = final_output
                            self.has_changes = True
                        self.exit_and_save()
                                    
                    if any_applied:
                        final_output = generate_output(tokens, self.use_sjis)
                        final_output = [l if l.endswith('\n') else l + '\n' for l in final_output]
                        self.lines[self.idx:fwd] = final_output
                        self.has_changes = True
                        self.idx += len(final_output)
                    else:
                        self.idx = fwd
                else:
                    self.idx += 1
                    
        except KeyboardInterrupt:
            print("\nInterrupted.")
            self.exit_and_save()

        self.exit_and_save()

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("file")
    parser.add_argument("line", type=int)
    parser.add_argument("-b", "--batch", type=int, default=2, help="Number of strings to prompt for at a time")
    parser.add_argument("-s", "--sjis", action="store_true", help="Enable Shift-JIS decoding and output as .sjis")
    parser.add_argument("-i", "--ignore-rules", action="store_true", help="Ignore symbol length/type rules (allows emoji)")
    parser.add_argument("-n", "--no-anchors", action="store_true", help="Process blocks even without explicit string/include anchors")
    parser.add_argument("-m", "--min-len", type=int, default=None, help="Override minimum length threshold for both ASCII and SJIS strings (Defaults: ASCII=4, SJIS=2)")
    args = parser.parse_args()
    
    # Resolve the unified min-len arg down to the respective types
    actual_min_ascii = args.min_len if args.min_len is not None else 4
    actual_min_sjis = args.min_len if args.min_len is not None else 2
    
    editor = AssemblyEditor(
        filepath=args.file, 
        start_line=args.line, 
        batch_size=args.batch, 
        use_sjis=args.sjis, 
        ignore_rules=args.ignore_rules, 
        no_anchors=args.no_anchors, 
        min_len=actual_min_ascii, 
        min_sjis_len=actual_min_sjis
    )
    editor.run()
