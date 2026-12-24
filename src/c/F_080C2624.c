#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"

void F_080C22F0(void);
void SetLayerAnim(u32, u32, u32);

s32 F_080C2624(void) {
    if (PdaScreen.substep > 448) {
        REG_WIN0H = 0x8686;
        REG_WIN0V = 0x1828;
        PdaScreen.substep = 0;
        F_080C22F0();
        SetLayerAnim(0, 6, 1);
        return 1;
    } else {
        u16 x;

        PdaScreen.substep += 6;
        x = (640 - PdaScreen.substep) % 256;
        if (x > 128) x += 256;
        AddOamEntry(x | 72 << 16, OBJ_32x16, OBJ_TILE(0x34C, 1, 10));
        return 0;
    }
}
