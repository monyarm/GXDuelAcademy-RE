#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound id);
void DrawYesNoAnswers(u16 choice);

/* 1 when one of the two is chosen: the password machine or to leave */
s32 RunSoldOutMenu(void) {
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
        if (ShopState.yes_no_choice == 0) ShopState.next_step = SHOP_STEP_PASSWORD_MACHINE;
        else ShopState.next_step = 0;
        PlaySfx(SOUND_CONFIRM);
        return 1;
    }
    return 0;
}
