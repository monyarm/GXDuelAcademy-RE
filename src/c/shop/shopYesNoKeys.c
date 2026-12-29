#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void DrawYesNoAnswers(u32 choice);
void PlaySfx(enum Sound);

/* 0 or 1 when chosen (B: 1), 2 until then */
s32 ShopYesNoKeys(void) {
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
