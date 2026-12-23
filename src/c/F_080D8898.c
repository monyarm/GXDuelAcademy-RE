#include "global.h"
#include "structs/ShopState.h"

/* slides the shop's window in (1) or out (3), 4 pixels a frame; 1 while it moves */
s32 F_080D8898(void) {
    struct ShopState *shop = &ShopState;
    u16 position;

    if (shop->slide & 1) {
        switch (shop->slide) {
            case 1:
                position = shop->slide_position + 4;
                if (position <= 143) {
                    shop->slide_position = position;
                    break;
                }
                shop->slide_position = 144;
                shop->slide = 2;
                break;
            case 3:
                position = shop->slide_position - 4;
                if (position > 24) {
                    shop->slide_position = position;
                    break;
                }
                shop->slide_position = 24;
                shop->slide = 0;
                break;
        }
        return 1;
    }
    return 0;
}
