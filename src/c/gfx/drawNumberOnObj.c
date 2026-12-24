#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

extern const u8 ui_deck_stat_glyphs[][32];

/* draws a number right-aligned into `width` OBJ tiles from `tile` on */
void DrawNumberOnObj(u16 tile, u16 number, u16 width) {
    s32 i;

    for (i = width; i > 0; i--) {
        u32 at = tile - 1;

        at += i;
        LoadTiles2D((u8 *)&OBJ_VRAM + at * 32, ui_deck_stat_glyphs[(u16)(number % 10u)], 1, 1);
        number = number / 10u;
    }
}
