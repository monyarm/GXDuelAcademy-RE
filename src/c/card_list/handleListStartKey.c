#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void PlaySfx(u32 id);
void PushCardListCommand(u32 command, u32 a, u32 b, u32 c);

/* START in a card list: goes on from the box that is open; 1 if it did */
s32 HandleListStartKey(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            PushCardListCommand(5, 0, 0, 0);
            PlaySfx(SOUND_CONFIRM);
            return 1;
        case 0:
        case 9:
        case 11:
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
        case 5:
            PushCardListCommand(32, 0, 0, 0);
            PushCardListCommand(4, CardListScreen.unk_1820_10, 0, 0);
            PlaySfx(SOUND_CONFIRM);
            return 1;
        default:
            return 0;
    }
    return 1;
}
