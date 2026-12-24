#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

extern const struct
{
    u16 unk_0;
    u16 unk_2;
    u16 cards;
    u16 price;
    u8 unk_8[8];
} pack_headers[];

void F_080D7190(u16 choice);
void PlaySfx(u32 id);

/* asks whether to buy the pack; returns 1 when it is in the basket */
s32 AskBuyPack(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != 0) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 0;
        F_080D7190(0);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != 1) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = 1;
        F_080D7190(1);
    }
    if (SysState.keys_pressed & KEY_A) {
        if (ShopState.yes_no_choice == 0) {
            if (ShopState.unk_74_15) {
                ShopState.basket[ShopState.pack]++;
                ShopState.basket_count++;
                ShopState.basket_price += pack_headers[ShopState.pack].price;
                ShopState.unk_74_15 = 0;
            }
            PlaySfx(SOUND_CONFIRM);
            ShopState.next_step = 6;
            return 1;
        }
        PlaySfx(SOUND_CONFIRM);
        ShopState.unk_74_15 = 0;
        ShopState.substep = 6;
        ShopState.next_step = 0;
    } else if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        ShopState.unk_74_15 = 0;
        ShopState.substep = 6;
    }
    return 0;
}
