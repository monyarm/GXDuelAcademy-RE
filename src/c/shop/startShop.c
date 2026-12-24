#include "global.h"
#include "structs/ShopState.h"

s32 StartShop(void) {
    InitShop();
    F_080D9D68(1);
    ShopState.step = 1;
    return 1;
}
