#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/cutin.h"
#include "structs/SysState.h"

void DrawSlidingMessage(u16 x);

/* it comes in, waits for a key or a second, and goes on, faster with a key held */
u16 SlideCutInText(void) {
    DrawSlidingMessage(DuelFieldState.text_width);
    switch (DuelFieldState.text_step) {
        case 0:
            DuelFieldState.text_width += 4;
            if (DuelFieldState.text_width >= 240) DuelFieldState.text_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & (KEY_A | KEY_B) || SysState.keys_held & KEY_R ||
                DuelFieldState.text_wait++ > 64)
                DuelFieldState.text_step++;
            return 0;
        case 2:
            if (DuelFieldState.text_width > CUTIN_TEXT_SPRITES * 32 + 240) {
                DuelFieldState.text_step++;
                return 0;
            }
            DuelFieldState.text_width += 2;
            if (SysState.keys_held & (KEY_A | KEY_B | KEY_R)) {
                DuelFieldState.text_width += 6;
                CUTIN_TEXT_SPOKEN += 6;
                GetFieldObject(1)->speed = 2;
            } else GetFieldObject(1)->speed = 1;
            return 0;
        default:
            return 1;
    }
}
