#include "global.h"

extern const u16 font_codes[];
s32 FindGlyph(u16 code);

/* whether a Shift-JIS character may not end a line: opening brackets */
s32 IsLineEndForbidden(u16 code) {
    code = font_codes[FindGlyph(code)];
    switch (code) {
        case 0x8169:
        case 0x8175:
            return 1;
    }
    return 0;
}
