#include "global.h"
#include "structs/TextBox.h"
#include "structs/TextState.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "game/textbox.h"

extern struct TextBox CardListTextBox;
void F_080B9D58(u16 message) {
    const char *text;
    u32 size;
    u32 flags = TEXT_BOX_LARGE_FONT;
    switch (message) {
        case 0:
            text = str_this_deck_cannot_be_edited;
            break;
        case 1:
            text = str_there_are_not_enough_related_cards;
            break;
        case 2:
            text = str_cannot_move_all_related_cards;
            break;
        case 3:
            text = str_there_are_not_enough_cards_in_the_deck_t;
            break;
        case 4:
            text = str_you_cannot_change_the_number_of_cards_in;
            break;
        case 5:
            text = str_you_have_too_many_forbidden_limited_card;
            break;
        case 6:
            text = str_select_card;
            break;
        case 7:
            text = str_before_duel_select_card_to_ante;
            break;
        default:
            return;
    }
    size = F_080B9C80(text, 20, 10, 1);
    DebugPrintf(str_dbgprint_d_n, size >> 16);
    DebugPrintf(str_dbgprint2_d_n, (u16)size);
    JustReturnsToo();
    if (size >> 16 > 9) flags = 0;
    InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, flags);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    CardListScreen.text_box_shown = 1;
}
