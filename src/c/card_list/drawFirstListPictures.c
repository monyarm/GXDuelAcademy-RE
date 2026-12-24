#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list_drawing.h"

void ShowFirstListNames(void);

#define CHOOSE_X                       \
    switch (CardListScreen.view) {     \
        case LIST_VIEW_SECOND:         \
        case LIST_VIEW_SMALL_PICTURES: \
            return;                    \
        case LIST_VIEW_BOTH:           \
            x = 0;                     \
            break;                     \
        default:                       \
            CLEAR_LEFT_SIDE();         \
            break;                     \
    }

DEFINE_DRAW_LIST_PICTURES(DrawFirstListPictures, 0, CHOOSE_X, ShowFirstListNames)
