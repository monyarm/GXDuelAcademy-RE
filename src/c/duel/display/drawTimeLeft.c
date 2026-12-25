#include "global.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/SysState.h"

s32 IsTimeWarningOn(s32 player, u32 time);

#define DIGIT_TILE 908

/* draws a time as h:mm:ss at the bottom right, in the second palette every other blink of the warning */
void DrawTimeLeft(u32 time) {
    u16 warning = IsTimeWarningOn(0, time);
    s32 palette = 1;
    u16 hours = time / 3600;
    u16 minutes = time / 60 - hours * 60;
    u16 seconds = time % 60;
    s32 i;

    if (warning && (SysState.frame_count >> 2 & 1)) palette = 2;
    AddOamEntry(SCREEN_POSITION(207, 116), OBJ_8x8, OBJ_TILE(hours % 10 + DIGIT_TILE, 0, palette));
    for (i = 0; i < 2; i++) {
        AddOamEntry(POSITION(219 - i * 5, 116), OBJ_8x8, OBJ_TILE(minutes % 10 + DIGIT_TILE, 0, palette));
        minutes /= 10;
        AddOamEntry(POSITION(231 - i * 5, 116), OBJ_8x8, OBJ_TILE(seconds % 10 + DIGIT_TILE, 0, palette));
        seconds /= 10;
        AddOamEntry(POSITION(i * 32 + 176, 112), OBJ_32x16, i * 4 + 844);
    }
}
