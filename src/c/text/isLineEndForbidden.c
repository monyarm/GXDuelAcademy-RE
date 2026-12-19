#include "global.h"

extern u16 font_codes[];

s32 IsLineEndForbidden(u16 a0) {
    s32 v0;
    u16 new_var;
    u16 *new_var2;
    new_var2 = font_codes;
    v0 = FindGlyph(a0);
    if ((font_codes[v0] == 33129) || ((new_var = new_var2[v0]) == 33141)) {
        return 1;
    } else {
        return 0;
    }
}
