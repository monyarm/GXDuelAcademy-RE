#ifndef GAME_LIST_EDGE_NAME_H
#define GAME_LIST_EDGE_NAME_H

#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawFirstListName(s32 row, struct CardListEntry *entry);
void DrawSecondListName(s32 row, struct CardListEntry *entry);
void PlaceFirstListNames(void);
void PlaceSecondListNames(void);

/* draws the name that a list scrolled into view, `below` rows under the top one */
#define DEFINE_DRAW_NAME_AT(name, below)                                           \
    void name(void) {                                                              \
        struct CardListHalf *list = &CardListData.lists[CardListData.active_list]; \
        u32 group = list->group;                                                   \
        s32 row = CardListScreen.scroll[CardListData.active_list].top + (below);   \
        struct CardListEntry *entry;                                               \
        u16 place;                                                                 \
                                                                                   \
        if (row < list->group_counts[group]) {                                     \
            place = list->groups[group][row];                                      \
            entry = &CardListData.lists[CardListData.active_list].entries[place];  \
        }                                                                          \
        if (CardListData.active_list == 1) DrawSecondListName(row, entry);         \
        else DrawFirstListName(row, entry);                                        \
        if (CardListData.active_list == 0) PlaceFirstListNames();                  \
        else PlaceSecondListNames();                                               \
    }

#endif
