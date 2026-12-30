#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void DrawYesNoAnswers(u32 choice);
void PlaySfx(enum Sound);

/* B is a no, too */
s32 ShopYesNoKeys(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (ShopState.yes_no_choice != SHOP_YES) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = SHOP_YES;
        DrawYesNoAnswers(SHOP_YES);
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (ShopState.yes_no_choice != SHOP_NO) PlaySfx(SOUND_CURSOR);
        ShopState.yes_no_choice = SHOP_NO;
        DrawYesNoAnswers(SHOP_NO);
    }
    if (SysState.keys_pressed & KEY_B) {
        PlaySfx(SOUND_CANCEL);
        return SHOP_NO;
    }
    if (SysState.keys_pressed & KEY_A) {
        PlaySfx(SOUND_CONFIRM);
        return ShopState.yes_no_choice;
    }
    return SHOP_NO_ANSWER_YET;
}
