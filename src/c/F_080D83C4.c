#include "global.h"
#include "structs/ShopState.h"
s32 RunPackOpening(void);
void F_080D7CBC(void);
void F_080D9D68(u32);
u16 F_080D7DF0(void);

/* opens a pack, then goes back to the shop */
s32 F_080D83C4(void) {
    switch (ShopState.substep) {
        case 0:
            if (RunPackOpening()) {
                F_080D7CBC();
                F_080D9D68(0);
                ShopState.step = 6;
                ShopState.substep++;
            }
            break;
        case 1:
            if (F_080D7DF0()) {
                ShopState.unk_70_27 = 0;
                ShopState.unk_74_0 = 0;
                ShopState.unk_E0 = 0;
                ShopState.substep = 1;
                ShopState.unk_E2 = 11;
                ShopState.step = 2;
            }
            break;
    }
    return 0;
}
