#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"

u32 FadeIn(u32 speed);
void F_080B986C(void);

s32 FadeInOpenedPack(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        if (PackOpening.step == 4) {
            CardListScreen.unk_1818_1 = 1;
            F_080B986C();
            CardListScreen.unk_1818_0 = 1;
            REG_DISPCNT |= DISPCNT_BG0;
        }
        return 1;
    }
    return 0;
}
