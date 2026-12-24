#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list_drawing.h"

#define CHOOSE_PLACE                   \
    switch (CardListScreen.view) {     \
        case LIST_VIEW_SECOND:         \
        case LIST_VIEW_SMALL_PICTURES: \
            return;                    \
        case LIST_VIEW_BOTH:           \
            width = 14;                \
            break;                     \
    }

DEFINE_PLACE_LIST_NAMES(PlaceFirstListNames, 0, 0x142, CHOOSE_PLACE)
