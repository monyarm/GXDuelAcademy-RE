#include "global.h"
#include "structs/ShopState.h"
s32 RunPackOpening(void);
void InitShop(void);
void LoadShopScreen(u32);
u16 FadeInShop(void);

/* then goes back to the shop */
s32 RunShopPackOpening(void) {
    switch (ShopState.substep) {
        case 0:
            if (RunPackOpening()) {
                InitShop();
                LoadShopScreen(0);
                ShopState.step = SHOP_STEP_OPEN_PACKS;
                ShopState.substep++;
            }
            break;
        case 1:
            if (FadeInShop()) {
                ShopState.text_box_offset = 0;
                ShopState.text_box_step = 0;
                ShopState.substep = SHOP_NEXT_TALK;
                ShopState.next_substep = SHOP_ASK_ANYTHING_ELSE;
                ShopState.step = SHOP_STEP_COUNTER;
            }
            break;
    }
    return 0;
}
