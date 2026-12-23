#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(u32, u32, u32, u32);
void PlaySfx(u32);

/* the B button of the card list, by what is open */
s32 F_080B47AC(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            PushCardListCommand(35, 0, 0, 0);
            return 1;
        case 9:
            PushCardListCommand(1, 0, 0, 0);
            if (CardListScreen.unk_180C_0) PlaySfx(SOUND_ERROR);
            else PlaySfx(SOUND_CANCEL);
            return 1;
        case 2:
            PushCardListCommand(22, 0, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
        case 4:
            PushCardListCommand(29, 0, 0, 0);
            PushCardListCommand(19, 0, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
        case 5:
            PushCardListCommand(32, 0, 0, 0);
            PushCardListCommand(19, 0, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
        case 11:
            PushCardListCommand(34, CardListData.deck, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
    }
    return 0;
}
