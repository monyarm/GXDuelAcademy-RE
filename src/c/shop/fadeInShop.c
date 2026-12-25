#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/ShopState.h"

s32 FadeIn(u32);

s32 FadeInShop(void) {
    if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
        REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG2) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
        REG_BLDALPHA = BLDALPHA_BUILD(8, 8);
        ShopState.points_shown = 1;
        REG_DISPCNT |= DISPCNT_BG2;
        return 1;
    }
    return 0;
}
