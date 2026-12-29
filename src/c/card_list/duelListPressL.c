#include "global.h"
#include "game/card_list.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(enum CardListCommand, u32, u32, u32);
s32 GoToNextListEntry(u32 back);

s32 DuelListPressL(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_CARDS:
            if (GoToNextListEntry(0)) return 1;
            break;
        case LIST_MODE_SORT_BOX:
            PushCardListCommand(LIST_COMMAND_SORT, CardListScreen.box_choice | SORT_DESCENDING, 0, 0);
            PushCardListCommand(LIST_COMMAND_CLOSE_SORT_BOX, 0, 0, 0);
            return 1;
    }
    return 0;
}
