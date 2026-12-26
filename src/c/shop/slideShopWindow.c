#include "global.h"
#include "structs/ShopState.h"

/* 4 pixels a frame; 1 while it moves */
s32 SlideShopWindow(void) {
    struct ShopState *shop = &ShopState;
    u16 position;

    if (shop->slide & 1) {
        switch (shop->slide) {
            case SHOP_WINDOW_COMES:
                position = shop->slide_position + 4;
                if (position <= 143) {
                    shop->slide_position = position;
                    break;
                }
                shop->slide_position = 144;
                shop->slide = SHOP_WINDOW_SHOWN;
                break;
            case SHOP_WINDOW_GOES:
                position = shop->slide_position - 4;
                if (position > 24) {
                    shop->slide_position = position;
                    break;
                }
                shop->slide_position = 24;
                shop->slide = SHOP_WINDOW_HIDDEN;
                break;
        }
        return 1;
    }
    return 0;
}
