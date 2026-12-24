#include "global.h"
#include "game/card_list.h"
#include "game/textbox.h"

void F_080B05BC(void) {
    if (!CardListScreen.scroll[0].drawing_names && !CardListScreen.scroll[1].drawing_names &&
        !CARD_LIST_BOX_MOVING && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
    }
}
