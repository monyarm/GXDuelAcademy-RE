#include "global.h"
#include "audio_ids.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

u16 F_080D2E50(void);
void StartChoosingGroup(void);
void PlaySfx(u32);

void F_080D36AC(void) {
    if (PackOpening.unk_17A4_25 == 0 && !F_080D2E50()) {
        if (SysState.keys_pressed & (KEY_B | KEY_UP)) {
            StartChoosingGroup();
            PackOpening.unk_17A4_9 = 1;
            PlaySfx(SOUND_CANCEL);
        } else if (SysState.keys_pressed & KEY_A) {
            PackOpening.unk_17A4_9 = 2;
            PlaySfx(SOUND_CONFIRM);
        }
    }
}
