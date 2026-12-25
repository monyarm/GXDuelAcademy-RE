#include "global.h"
#include "game/shop_lines.h"

s32 CountPacksOnSale(void);

void ShopService(void) {
    if (CountPacksOnSale() == 0) {
        SayLine(str_dorothy_sold_out, REGION_JP ? 34 : 30, 2);
        ShopState.next_substep = 12;
    } else {
        SayLine(str_dorothy_anything_catch_your_eye, REGION_JP ? 22 : 26, 0);
        ShopState.next_substep = 4;
    }
}
