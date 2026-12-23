#include "global.h"
#include "structs/SaveData.h"
#include "structs/CardListScreen.h"

extern u8 CardListScreen_[] asm("CardListScreen");

void F_080B9598(void);
void F_080B986C(void);
s32 FadeIn(s32 a);

s32 F_080B056C(void) {
    F_080B9598();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        u8 *p;

        F_080B986C();
        p = CardListScreen_;
        p[0x1818] |= 1;
        REG_DISPCNT |= 0x100;
        return 1;
    }
    return 0;
}
