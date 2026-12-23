#include "global.h"
#include "structs/ShopState.h"
void *F_080BD608(void);
void F_080D99E0(u32, u32, u32);
s32 DialogUpdateAndCheckBusy(void);

s32 F_080D9794(void) {
    if (F_080BD608() != NULL) {
        ShopState.unk_D8_6 = 1;
    } else {
        ShopState.unk_D8_6 = 0;
        ShopState.unk_DD = 0;
        F_080D99E0(ShopState.unk_D8_1, ShopState.unk_DC, 0);
    }
    if (DialogUpdateAndCheckBusy()) {
        ShopState.unk_D8_6 = 0;
        ShopState.unk_DD = 0;
        F_080D99E0(ShopState.unk_D8_1, ShopState.unk_DC, 0);
        return 1;
    }
    return 0;
}
