#include "global.h"
#include "game/text.h"

extern const u16 font_codes[];

/* whether a Shift-JIS character may not end a line: opening brackets */
u16 IsLineEndForbidden(u16 code) {
    code = font_codes[FindGlyph(code)];
    switch (code) {
        case 0x8169:
        case 0x8175:
            return 1;
    }
    return 0;
}
