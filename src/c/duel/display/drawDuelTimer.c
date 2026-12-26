#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

s32 IsTimeWarningOn(s32 player, u32 time);

#define DIGIT(number) (palette << 12 | (number) % 10 + 999)

/* draws the time a duel has left as h:mm:ss; its colour blinks during a warning */
void DrawDuelTimer(u32 seconds) {
    u16 warning = IsTimeWarningOn(0, seconds);
    s32 palette = 9;
    u16 hours = seconds / 3600;
    u16 minutes = seconds / 60 - hours * 60;
    u16 rest = seconds % 60;
    s32 i;

    if (warning && HAS_BIT(SysState.frame_count, 2)) palette = 10;
    AddOamEntry(SCREEN_POSITION(15, 116), OBJ_8x8, DIGIT(hours));
    for (i = 0; i <= 1; i++) {
        AddOamEntry(SCREEN_POSITION(27 - i * 5, 116), OBJ_8x8, DIGIT(minutes));
        minutes /= 10;
        AddOamEntry(SCREEN_POSITION(39 - i * 5, 116), OBJ_8x8, DIGIT(rest));
        rest /= 10;
    }
}
