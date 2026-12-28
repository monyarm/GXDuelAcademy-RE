#include "global.h"
#include "audio_ids.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

u16 F_080D2E50(void);
void StartChoosingGroup(void);
void PlaySfx(u32);

void RunOpenedCardListInput(void) {
    if (PackOpening.animation_state == 0 && !F_080D2E50()) {
        if (SysState.keys_pressed & (KEY_B | KEY_UP)) {
            StartChoosingGroup();
            PackOpening.list_step = 1;
            PlaySfx(SOUND_CANCEL);
        } else if (SysState.keys_pressed & KEY_A) {
            PackOpening.list_step = 2;
            PlaySfx(SOUND_CONFIRM);
        }
    }
}
