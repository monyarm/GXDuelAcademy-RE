#include "global.h"
#include "structs/ShopState.h"

s32 StartShop(void) {
    InitShop();
    LoadShopScreen(SHOP_SCREEN_ENTERED);
    ShopState.step = SHOP_STEP_FADE_IN;
    return 1;
}
