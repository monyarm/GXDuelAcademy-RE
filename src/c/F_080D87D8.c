#include "global.h"
#include "audio_ids.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void PlaySfx(u32 id);
void DrawYesNoAnswers(u16 choice);

s32 F_080D87D8(void) {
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
        if (ShopState.yes_no_choice == 0) ShopState.next_step = 8;
        else ShopState.next_step = 0;
        PlaySfx(SOUND_CONFIRM);
        return 1;
    }
    return 0;
}
