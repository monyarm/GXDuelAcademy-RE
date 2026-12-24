#include "global.h"
#include "structs/SaveData.h"

s32 FadeOutSettingsScreen(void) {
    REG_DISPCNT = 65023 & REG_DISPCNT;
    FastClearMemory((u32)&OAM, sizeof(OAM), (u32)&REG_DISPCNT);
    if (FadeOut(SAVE_ANIMATION_SPEED + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
