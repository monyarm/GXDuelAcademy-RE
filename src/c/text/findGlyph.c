#include "global.h"
#include "game/text.h"
#include "structs/TextState.h"
extern const u16 font_glyph_count;
extern const u16 font_codes[];

/* the number of a Shift-JIS character's glyph; the user-defined ones (0xF0..) are numbered by their code */
s32 FindGlyph(u16 code) {
    s32 low = 0;
    s32 high = font_glyph_count - 1;

    if (code > 0xEFFF) return (code & 127) | (code & 0xF00) / 2;
    for (;;) {
        s32 middle = (low + high) / 2;
        u16 found = font_codes[middle];

        if (found == code) return middle;
        if (low == high) return 0;
        if (code > found) low = middle;
        if (code < found) high = middle;
        if ((low + high) / 2 == middle) low = high;
    }
}
