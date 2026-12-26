#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 IsFusionDeckShown(void);

u16 HasFusionGroups(void) {
    struct CardListData *data = &CardListData;

    switch (data->screen) {
        default:
            return 0;
        case LIST_SCREEN_DECK_EDITOR:
            if (CardListScreen.deck_part != DECK_PART_FUSION ||
                (&data->lists[data->active_list])->source != CARD_LIST_DECK)
                return 0;
            return 1;
        case LIST_SCREEN_DUEL:
            return IsFusionDeckShown();
    }
}
