#include "global.h"
#include "structs/ShopState.h"

s32 StartShop(void) {
    InitShop();
    LoadShopScreen(1);
    ShopState.step = SHOP_STEP_FADE_IN;
    return 1;
}
