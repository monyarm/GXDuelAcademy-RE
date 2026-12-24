#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
u32 DrawAsciiGlyph(u32 character, s32 x, s32 y, u32 color);
u32 DrawSjisGlyph(u32 character, s32 x, s32 y, u32 color);

/* draws the next character of a text with an outline and steps over it; its width */
u32 DrawOutlinedCharacter(const u8 **text, s32 x) {
    u32 width = 0;
    const u8 *p = *text;

    if ((s8)*p >= 0) {
        if (*p == '@') {
            *text = p + 2;
        } else {
            DrawAsciiGlyph(*p, x + 1, 1, TEXT_OUTLINE | TEXT_UNREAD | 9);
            width = DrawAsciiGlyph(**text, x + 1, 1, TEXT_UNREAD | 7);
            *text = *text + 1;
        }
    } else {
        u32 character = p[0] << 8 | p[1];

        DrawSjisGlyph(character, x + 1, 1, TEXT_OUTLINE | TEXT_UNREAD | 9);
        width = DrawSjisGlyph(character, x + 1, 1, TEXT_UNREAD | 7);
        *text = *text + 2;
    }
    return width;
}
