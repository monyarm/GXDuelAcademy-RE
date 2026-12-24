#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#define POS(x, y) ((u8)(x) | (u8)(y) << 8)
extern const u32 font_desc_width[2][2];
void DrawStringOnMap(u16 a0, u16 position, void *a2, const u8 *text) {
    s32 x = (u8)position;
    s32 y = position >> 8;
    while (*text) {
        if (*(const s8 *)text >= 0) {
            DrawAsciiGlyphOnMap(a0, POS(x, y), a2, *text);
            x += font_desc_width[1][TextState.large];
            text++;
        } else {
            u32 code = text[0] << 8 | text[1];
            DrawSjisGlyphOnMap(a0, POS(x, y), a2, FindGlyph(code));
            x += font_desc_width[0][TextState.large];
            text += 2;
        }
    }
}
