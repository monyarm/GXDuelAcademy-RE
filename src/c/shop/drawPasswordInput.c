#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

/* draws the password's digits, the chosen one in another palette, and dashes for those not entered */
void DrawPasswordInput(void) {
    s32 i;

    for (i = 0; i <= PASSWORD_SCREEN->last; i++) {
        if (i == PASSWORD_SCREEN->cursor)
            AddOamEntry(POSITION(i * 12 + 128, 71), OBJ_16x16,
                        (PASSWORD_SCREEN->digits[i] * 2 + 128) | 0x7400);
        else
            AddOamEntry(POSITION(i * 12 + 128, 71), OBJ_16x16,
                        (PASSWORD_SCREEN->digits[i] * 2 + 128) | 0x6400);
    }
    for (; i <= 7; i++) AddOamEntry(POSITION(i * 12 + 128, 71), OBJ_16x16, OBJ_TILE(0x80, 1, 5));
}
