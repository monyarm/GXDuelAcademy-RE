#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void F_080D7190(u32 choice);
void PlaySfx(u32);

/* the keys of a yes or no question in the shop: 0 or 1 when chosen (B: 1), 2 until then */
s32 ShopYesNoKeys(void) {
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
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    if (SysState.keys_pressed & KEY_A) {
        PlaySfx(SOUND_CONFIRM);
        return ShopState.yes_no_choice;
    }
    return 2;
}
