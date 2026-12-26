#include "global.h"
#include "game/screen.h"
#include "structs/SaveData.h"
#include "structs/ShopState.h"
void FadeOutMusic(void);
void OpenBasketPacks(void);
void InitPasswordScreen(void);

/* pays for the packs, or goes on with another part */
s32 LeaveShopPart(void) {
    STOP_SCREEN();
    switch (ShopState.next_step) {
        case SHOP_STEP_OPEN_PACKS:
            if (SaveData.duel_points < ShopState.basket_price) SaveData.duel_points = 0;
            else SaveData.duel_points -= ShopState.basket_price;
            OpenBasketPacks();
            ShopState.step = SHOP_STEP_OPEN_PACKS;
            break;
        case SHOP_STEP_PASSWORD_MACHINE:
            InitPasswordScreen();
            ShopState.step = SHOP_STEP_PASSWORD_MACHINE;
            break;
        default:
            if (ShopState.sadie) FadeOutMusic();
            return 1;
    }
    return 0;
}
