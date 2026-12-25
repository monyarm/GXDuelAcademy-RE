#include "global.h"
#include "game/gfx.h"
#include "structs/SaveData.h"

s32 DrawAsciiGlyph(u8 character, u32 x, u32 y, u16 color);
s32 DrawSjisGlyph(u16 character, u32 x, u32 y, u16 color);

s32 DrawCharacter(u16 character, u32 x, u32 y, u16 color) {
    s32 width;

    if (REGION_JP ? SaveData.cards[0].language != 0 : !IS_JAPANESE_ROM())
        width = DrawAsciiGlyph(character, x, y, color);
    else width = DrawSjisGlyph(character, x, y, color);
    return width;
}
