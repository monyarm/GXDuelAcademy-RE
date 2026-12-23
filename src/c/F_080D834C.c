#include "global.h"
#include "structs/ShopState.h"

s32 F_080D834C(void) {
    int new_var;
    s32 v0;
    v0 = ShopState.substep;
    switch (v0) {
        case 0:
            if (1) {
                if (F_080D61D4() != 0) {
                    F_080D7CBC();
                    F_080D9D68(0);
                    ShopState.step = 8;
                    ShopState.substep = ShopState.substep + 1;
                }
                break;
            }

        case 1:
            new_var = -32;
            if ((F_080D7DF0() << 16) != 0) {
                ((u8 *)(&ShopState))[115] = 7 & ((u8 *)(&ShopState))[115];
                *((u8 *)((((u32)(&ShopState)) + 115) + 1)) =
                    new_var & (*((u8 *)((((u32)(&ShopState)) + 115) + 1)));
                *((u8 *)(((((u32)(&ShopState)) + 115) + 1) + 108)) = 0;
                ShopState.substep = v0;
                *((u8 *)((((((u32)(&ShopState)) + 115) + 1) + 108) + 2)) = 4;
                *((u8 *)(((((((u32)(&ShopState)) + 115) + 1) + 108) + 2) - 3)) = 2;
            }
            break;
    }

    return 0;
}
