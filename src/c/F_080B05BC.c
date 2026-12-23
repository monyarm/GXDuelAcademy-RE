#include "global.h"
#include "game/card_list.h"
#include "game/textbox.h"

void F_080B05BC(void) {
    if (!CardListScreen.unk_1804_0 && !CardListScreen.unk_1808_0 && !CARD_LIST_BOX_MOVING && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
    }
}
