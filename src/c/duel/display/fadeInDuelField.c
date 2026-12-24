#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

s32 FadeIn(s32 speed);
void F_08099A84(void);

s32 FadeInDuelField(void) {
    switch (DuelFieldState.step) {
        case 0:
            F_08099A84();
            REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
            DuelFieldState.step++;
            break;
        case 1:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
                DuelFieldState.step = 0;
                return 1;
            }
            break;
    }
    return 0;
}
