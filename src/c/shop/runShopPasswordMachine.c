#include "global.h"
#include "structs/ShopState.h"

s32 RunPasswordMachine(void);
void InitShop(void);
void LoadShopScreen(enum ShopScreen screen);
u16 FadeInShop(void);

/* then goes back to the shop */
s32 RunShopPasswordMachine(void) {
    switch (ShopState.substep) {
        case 0:
            if (RunPasswordMachine()) {
                InitShop();
                LoadShopScreen(SHOP_SCREEN_COUNTER);
                ShopState.step = SHOP_STEP_PASSWORD_MACHINE;
                ShopState.substep++;
            }
            break;
        case 1:
            if (FadeInShop()) {
                ShopState.text_box_offset = 0;
                ShopState.text_box_step = 0;
                ShopState.substep = SHOP_NEXT_TALK;
                ShopState.next_substep = SHOP_MENU;
                ShopState.step = SHOP_STEP_COUNTER;
            }
            break;
    }
    return 0;
}
