#include "global.h"
#include "game/screen.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"
void FadeOutMusic(void);
void OpenBasketPacks(void);
void F_080D57A8(void);

/* leaves the shop's part: pays for the packs, or goes on with another part */
s32 F_080D82A4(void) {
    STOP_SCREEN();
    switch (ShopState.next_step) {
        case 6:
            if (SaveData.duel_points < ShopState.basket_price) SaveData.duel_points = 0;
            else SaveData.duel_points -= ShopState.basket_price;
            OpenBasketPacks();
            ShopState.step = 6;
            break;
        case 8:
            F_080D57A8();
            ShopState.step = 8;
            break;
        default:
            if (ShopState.sadie) FadeOutMusic();
            return 1;
    }
    return 0;
}
