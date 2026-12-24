#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list_drawing.h"

#define CHOOSE_PLACE                                         \
    if (CardListData.screen != LIST_SCREEN_DECK_EDITOR &&    \
        CardListData.screen != LIST_SCREEN_SIDE_DECK_EDITOR) \
        return;                                              \
    switch (CardListScreen.view) {                           \
        case LIST_VIEW_FIRST:                                \
            return;                                          \
        case LIST_VIEW_BOTH:                                 \
            x = 15;                                          \
            width = 14;                                      \
            break;                                           \
        case LIST_VIEW_SMALL_PICTURES:                       \
            x = 10;                                          \
            width = 19;                                      \
            break;                                           \
    }

DEFINE_PLACE_LIST_NAMES(PlaceSecondListNames, 1, 0x29E, CHOOSE_PLACE)
