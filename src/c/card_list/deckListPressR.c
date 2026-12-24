#include "global.h"
#include "game/card_list_keys.h"

s32 DeckListPressR(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_SORT_BOX:
            PushCardListCommand(LIST_COMMAND_CLOSE_SORT_BOX, 0, 0, 0);
            PushCardListCommand(LIST_COMMAND_SORT, CardListScreen.box_choice, 0, 0);
            return 1;
    }
    return 0;
}
