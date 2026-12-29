#include "global.h"
#include "audio_ids.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

u16 SwitchOpenedPack(void);
void StartChoosingGroup(void);
void PlaySfx(enum Sound);

void RunOpenedCardListInput(void) {
    if (PackOpening.animation_state == 0 && !SwitchOpenedPack()) {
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
