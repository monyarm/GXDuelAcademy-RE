#include "global.h"
#include "game/card_list.h"
#include "game/textbox.h"

void RunCardListTextBox(void) {
    if (!CardListScreen.scroll[0].drawing_names && !CardListScreen.scroll[1].drawing_names &&
        !CHOSEN_CARD_MOVES && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadCardListSprites();
    }
}
