#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list_drawing.h"

void ShowSecondListNames(void);

#define CHOOSE_X                                                                         \
    if (CardListData.screen != LIST_SCREEN_DECK_EDITOR &&                                \
        CardListData.screen != LIST_SCREEN_SIDE_DECK_EDITOR)                             \
        return;                                                                          \
    switch (CardListScreen.view) {                                                       \
        case LIST_VIEW_FIRST:                                                            \
            return;                                                                      \
        case LIST_VIEW_BOTH:                                                             \
            x = 15;                                                                      \
            break;                                                                       \
        case LIST_VIEW_SMALL_PICTURES:                                                   \
            x = 11;                                                                      \
            y = FIRST_ROW;                                                               \
            for (row = 0; row < MAP_ROWS; row++) CardListScreen.bg_maps[1][y++][10] = 0; \
            break;                                                                       \
        default:                                                                         \
            CLEAR_LEFT_SIDE();                                                           \
            break;                                                                       \
    }

DEFINE_DRAW_LIST_PICTURES(DrawSecondListPictures, 1, CHOOSE_X, ShowSecondListNames)
