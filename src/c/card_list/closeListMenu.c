#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawListMenuBox(u16 frame);

/* 1 when it is gone */
s32 CloseListMenu(void) {
    switch (CardListScreen.box_step) {
        case 0:
            CardListQueue.box_moving = 1;
            CardListScreen.mode = LIST_MODE_CARDS;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            DrawListMenuBox(8);
            break;
        case 1:
            if (CardListScreen.box_frame > 8) {
                if (CardListScreen.deck_list_shown) CardListScreen.mode = LIST_MODE_DECKS;
                else if (CardListData.lists[CardListData.active_list]
                             .group_counts[CardListData.lists[CardListData.active_list].group] == 0)
                    CardListScreen.mode = LIST_MODE_EMPTY;
                CardListQueue.box_moving = 0;
                CardListScreen.box_step = 0;
                CardListScreen.box_frame = 0;
                return 1;
            }
            DrawListMenuBox(8 - CardListScreen.box_frame);
            CardListScreen.box_frame++;
            break;
    }
    return 0;
}
