#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(u32, u32, u32, u32);
void PlaySfx(u32);

s32 F_08086F74(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            PushCardListCommand(5, 0, 0, 0);
            PlaySfx(SOUND_CONFIRM);
            return 1;
        case 0:
        case 9:
            CardListScreen.unk_180C_10 = 0;
            CardListScreen.unk_180C_9 = 0;
            CardListScreen.unk_180C_18 = 0;
            CardListScreen.unk_180C_11 = 0;
            PushCardListCommand(19, 0, 0, 0);
            PlaySfx(SOUND_CONFIRM);
            return 1;
        case 2:
            PushCardListCommand(22, 0, 0, 0);
            PushCardListCommand(21, CardListScreen.menu_entry, 0, 0);
            return 1;
        case 4:
            PushCardListCommand(29, 0, 0, 0);
            PushCardListCommand(3, CardListScreen.unk_1820_10, 0, 0);
            PlaySfx(SOUND_CONFIRM);
            return 1;
    }
    return 0;
}
