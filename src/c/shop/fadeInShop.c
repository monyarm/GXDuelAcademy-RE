#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ShopState.h"

s32 FadeIn(u32);

s32 FadeInShop(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        REG_BLDCNT = 0x3F44;
        REG_BLDALPHA = 0x808;
        ShopState.points_shown = 1;
        REG_DISPCNT |= DISPCNT_BG2;
        return 1;
    }
    return 0;
}
