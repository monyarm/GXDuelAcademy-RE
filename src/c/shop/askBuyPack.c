#include "global.h"
#include "audio_ids.h"
#include "structs/PackHeader.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void DrawYesNoAnswers(u16 choice);
void PlaySfx(enum Sound id);

/* 1 when it is in the basket */
s32 AskBuyPack(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != 0) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 0;
        DrawYesNoAnswers(0);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != 1) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 1;
        DrawYesNoAnswers(1);
    }
    if (SysState.keys_pressed & KEY_A) {
        if (ShopState.yes_no_choice == 0) {
            if (ShopState.buying_shown) {
                ShopState.basket[ShopState.pack]++;
                ShopState.basket_count++;
                ShopState.basket_price += pack_headers[ShopState.pack].price;
                ShopState.buying_shown = 0;
            }
            PlaySfx(SOUND_CONFIRM);
            ShopState.next_step = SHOP_STEP_OPEN_PACKS;
            return 1;
        }
        PlaySfx(SOUND_CONFIRM);
        ShopState.buying_shown = 0;
        ShopState.substep = SHOP_SHOW_PACKS;
        ShopState.next_step = 0;
    } else if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        ShopState.buying_shown = 0;
        ShopState.substep = SHOP_SHOW_PACKS;
    }
    return 0;
}
