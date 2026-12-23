#include "global.h"
#include "game/card_list.h"
#include "game/textbox.h"

void F_080B05BC(void) {
    if (!CardListScreen.scroll[0].unk_0_0 && !CardListScreen.scroll[1].unk_0_0 && !CARD_LIST_BOX_MOVING &&
        RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
    }
}
