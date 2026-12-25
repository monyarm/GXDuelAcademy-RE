#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/ScreenWork.h"
void DrawEnteredName(void) {
    s32 i;
    const u8 *text = (u8 *)&ScreenWork + 4;
    s32 x = 2;
    s32 y = 6;
    u16 *map;
    u16 tile;
    s32 column;
    TextState.large = 1;
    InitTextCanvas(9, 3);
    for (i = 0; i <= 7 && *text; i++) {
        if (*(const s8 *)text >= 0) {
            DrawAsciiGlyph(*text, x - 1, y + 1, 15);
            DrawAsciiGlyph(*text, x - 1, y, 7);
            x += 8;
            text++;
        } else {
            DrawSjisGlyph(text[0] << 8 | text[1], x, y + 1, 15);
            DrawSjisGlyph(text[0] << 8 | text[1], x, y, 7);
            i++;
            x += 16;
            text += 2;
        }
    }
    CopyTextToBg(BG_TILE_ADDRESS(2, 2), 0);
    map = BG_MAP_CELL(3, 11, 0);
    tile = 2;
    for (i = 0; i <= 2; i++) {
        for (column = 0; column <= 8; column++) map[column] = tile++;
        map += 32;
    }
}
