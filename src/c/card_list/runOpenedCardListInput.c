#include "global.h"
#include "audio_ids.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

u16 SwitchOpenedPack(void);
void StartChoosingGroup(void);
void PlaySfx(enum Sound);

void RunOpenedCardListInput(void) {
    if (PackOpening.animation_state == PACK_LIST_STILL && !SwitchOpenedPack()) {
        if (SysState.keys_pressed & (KEY_B | KEY_UP)) {
            StartChoosingGroup();
            PackOpening.mode = LIST_MODE_GROUPS;
            PlaySfx(SOUND_CANCEL);
        } else if (SysState.keys_pressed & KEY_A) {
            PackOpening.mode = LIST_MODE_MENU;
            PlaySfx(SOUND_CONFIRM);
        }
    }
}
