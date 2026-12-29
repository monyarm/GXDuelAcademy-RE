#include "global.h"
#include "game/card_list_keys.h"

s32 DuelListPressStart(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_CARDS:
            PushCardListCommand(LIST_COMMAND_SHOW_DETAILS, 0, 0, 0);
            return 1;
    }
    return 0;
}
