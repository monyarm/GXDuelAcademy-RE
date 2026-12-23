#include "global.h"
#include "structs/ShopState.h"

s32 F_080D7DD0(void) {
    InitShop();
    F_080D9D68(1);
    ShopState.step = 1;
    return 1;
}
