#include "global.h"
#include "game/screen.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"
void F_080E6E10(void);
void F_080D16F0(void);
void F_080D57A8(void);

/* leaves the shop's part: pays for the packs, or goes on with another part */
s32 F_080D82A4(void) {
    STOP_SCREEN();
    switch (ShopState.unk_E1) {
        case 6:
            if (SaveData.duel_points < ShopState.unk_0) SaveData.duel_points = 0;
            else SaveData.duel_points -= ShopState.unk_0;
            F_080D16F0();
            ShopState.step = 6;
            break;
        case 8:
            F_080D57A8();
            ShopState.step = 8;
            break;
        default:
            if (ShopState.unk_D8_0) F_080E6E10();
            return 1;
    }
    return 0;
}
