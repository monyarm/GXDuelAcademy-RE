#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

void PlaySfx(u32 id);
void PushCardListCommand(u32 command, u32 a, u32 b, u32 c);

/* the shoulder keys in a card list: the entry before or after the chosen one (`next`) */
s32 F_080860B8(u16 next) {
    struct CardListData *data = &CardListData;
    u16 position = CardListScreen.scroll[0].top + CardListScreen.scroll[0].cursor;
    u16 entry;

    CardListScreen.unk_1818_1 = 0;
    switch (CardListParams.unk_8_0) {
        case 7:
            entry = position;
            if (next) {
                if (entry < data->unk_0[0].count - 1) entry++;
            } else if (entry != 0) entry--;
            if (entry == position) {
                PlaySfx(SOUND_ERROR);
                return 0;
            }
            PushCardListCommand(40, entry, 0, 0);
            break;
        case 0:
            return 0;
        case 8:
        case 9:
            if (next) PushCardListCommand(41, data->unk_0[0].unk_70C0_0, 0, 0);
            else PushCardListCommand(42, data->unk_0[0].unk_70C0_0, 0, 0);
            break;
        default:
            PushCardListCommand(39, data->unk_0[0].unk_70C0_0, 0, 0);
            break;
    }
    return 1;
}
