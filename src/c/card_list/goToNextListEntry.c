#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

void PlaySfx(enum Sound id);
void PushCardListCommand(enum CardListCommand command, u32 a, u32 b, u32 c);

/* the shoulder keys: the entry before or after the chosen one (`next`) */
s32 GoToNextListEntry(u16 next) {
    struct CardListData *data = &CardListData;
    u16 position = CardListScreen.scroll[0].top + CardListScreen.scroll[0].cursor;
    u16 entry;

    CardListScreen.mode = LIST_MODE_CARDS;
    switch (CardListParams.purpose) {
        case LIST_PUT_IN_ORDER:
            entry = position;
            if (next) {
                if (entry < data->lists[0].count - 1) entry++;
            } else if (entry != 0) entry--;
            if (entry == position) {
                PlaySfx(SOUND_ERROR);
                return 0;
            }
            PushCardListCommand(LIST_COMMAND_MOVE_CARD, entry, 0, 0);
            break;
        case LIST_SHOWN:
            return 0;
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            if (next) PushCardListCommand(LIST_COMMAND_ADD_COUNTER, data->lists[0].chosen, 0, 0);
            else PushCardListCommand(LIST_COMMAND_REMOVE_COUNTER, data->lists[0].chosen, 0, 0);
            break;
        default:
            PushCardListCommand(LIST_COMMAND_TOGGLE_CARD, data->lists[0].chosen, 0, 0);
            break;
    }
    return 1;
}
