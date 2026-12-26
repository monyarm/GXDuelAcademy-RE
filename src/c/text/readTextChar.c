#include "global.h"

extern const u16 font_codes[];
s32 FindGlyph(u16 code);

/* a character of a text as two bytes; a user-defined one as the Shift-JIS character it stands for */
s32 ReadTextChar(const u8 *text) {
    u32 code;

    if (*(s8 *)text >= 0) return *text << 8;
    code = HALFWORD(text[1], *text);
    if (code > 0xEFFF) code = font_codes[FindGlyph(code)];
    return code;
}
