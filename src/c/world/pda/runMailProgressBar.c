#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void ShowMailProgressBar(void);
void SetLayerAnim(u32, u32, u32);

s32 RunMailProgressBar(void) {
    if (PdaScreen.substep > 448) {
        REG_WIN0H = WINDOW_RANGE(134, 134);
        REG_WIN0V = WINDOW_RANGE(24, 40);
        PdaScreen.substep = 0;
        ShowMailProgressBar();
        SetLayerAnim(0, 6, 1);
        return 1;
    } else {
        u16 x;

        PdaScreen.substep += 6;
        x = (640 - PdaScreen.substep) % 256;
        if (x > 128) x += 256;
        AddOamEntry(POSITION(x, 72), OBJ_32x16, OBJ_TILE(0x34C, 1, 10));
        return 0;
    }
}
