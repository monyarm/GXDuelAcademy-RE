#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void PlaySfx(u32);
void PushCardListCommand(u32, u32, u32, u32);

s32 F_080871A8(void) {
    switch (CardListScreen.unk_1818_1) {
        case 0:
            if (CardListScreen.unk_180C_9) {
                CardListScreen.unk_180C_10 = 0;
                CardListScreen.unk_180C_9 = 0;
                CardListScreen.unk_180C_18 = 0;
                CardListScreen.unk_180C_11 = 0;
                PushCardListCommand(1, 0, 0, 0);
                if (CardListScreen.unk_180C_0) PlaySfx(SOUND_ERROR);
                else PlaySfx(SOUND_CANCEL);
                return 1;
            }
            break;
        case 8:
            PushCardListCommand(18, CardListScreen.unk_18EC, 0, 0);
            return 1;
    }
    return 0;
}
