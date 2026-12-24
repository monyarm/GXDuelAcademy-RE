#include "global.h"
#include "structs/ShopState.h"
s32 RunPackOpening(void);
void InitShop(void);
void F_080D9D68(u32);
u16 F_080D7DF0(void);

/* opens a pack, then goes back to the shop */
s32 F_080D83C4(void) {
    switch (ShopState.substep) {
        case 0:
            if (RunPackOpening()) {
                InitShop();
                F_080D9D68(0);
                ShopState.step = 6;
                ShopState.substep++;
            }
            break;
        case 1:
            if (F_080D7DF0()) {
                ShopState.text_box_offset = 0;
                ShopState.text_box_step = 0;
                ShopState.substep = 1;
                ShopState.next_substep = 11;
                ShopState.step = 2;
            }
            break;
    }
    return 0;
}
