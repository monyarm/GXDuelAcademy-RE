#include "global.h"
#include "game/list_edge_name.h"

#define NAMES_SHOWN 6

/* draws the next name of `list`; the last one ends the drawing */
#define DRAW_NEXT_NAME(DrawName, PlaceNames)                               \
    group = list->group;                                                   \
    at = scroll->names_drawn + scroll->top;                                \
    if (at < list->group_counts[group]) {                                  \
        entry = &list->entries[list->groups[group][at]];                   \
        DrawName(at, entry);                                               \
        scroll->names_drawn++;                                             \
        PlaceNames();                                                      \
        if (scroll->names_drawn >= NAMES_SHOWN) scroll->drawing_names = 0; \
    } else scroll->drawing_names = 0;

/* draws the names of both lists one a frame, while the picture of the chosen card does not move */
void RunListNameDrawing(void) {
    struct CardListScroll *scroll;
    struct CardListHalf *list;
    struct CardListEntry *entry;
    s32 at, group;

    if ((CardListScreen.card_motion & CARD_MOTION_MASK) > CARD_MOTION_SHOWN) return;
    scroll = &CardListScreen.scroll[0];
    if (scroll->drawing_names && !scroll->as_pictures) {
        list = &CardListData.lists[0];
        DRAW_NEXT_NAME(DrawFirstListName, PlaceFirstListNames);
    } else scroll->drawing_names = 0;

    scroll = &CardListScreen.scroll[1];
    if (scroll->drawing_names && !scroll->as_pictures) {
        if (CardListData.screen != LIST_SCREEN_DECK_EDITOR &&
            CardListData.screen != LIST_SCREEN_SIDE_DECK_EDITOR) {
            scroll->drawing_names = 0;
        } else {
            list = &CardListData.lists[1];
            DRAW_NEXT_NAME(DrawSecondListName, PlaceSecondListNames);
        }
    } else scroll->drawing_names = 0;
}
