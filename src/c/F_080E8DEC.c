#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

struct Off0
{
    u8 _pad0[8];
    u16 m8;
};
s32 F_080E8DEC(void) {
    F_080E84C0();
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) != 0) {
        if (((struct Off0 *)&ScreenWork)->m8 != 0) {
            PlayMusic(18);
        } else {
            PlayMusic(45);
        }
        return 1;
    } else {
        return 0;
    }
}
