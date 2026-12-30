#include "global.h"
#include "structs/CardListData.h"
#include "game/deck_edit_boxes.h"

u16 HasFusionGroups(void);
void DrawNameBubble(u32 kind, u32 name, u32 position);

/* its name over the chosen column */
void DrawChosenColumnName(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    s32 name = list->group;

    if (HasFusionGroups()) {
        switch (name) {
            case 4:
            case 5:
            case 6:
                name += 6;
                break;
        }
    }
    DrawNameBubble(0, name, POSITION(deck_edit_card_columns[list->group] + 6, 36));
}
