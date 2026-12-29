#include "global.h"
#include "game/card_list.h"
#include "structs/TextBox.h"
#include "structs/TextState.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "game/textbox.h"

extern struct TextBox CardListTextBox;
void ShowCardListMessage(CardListMessage16 message) {
    const char *text;
    u32 size;
    enum TextBoxFlag flags = TEXT_BOX_LARGE_FONT;
    switch (message) {
        case LIST_MESSAGE_DECK_NOT_EDITABLE:
            text = str_this_deck_cannot_be_edited;
            break;
        case LIST_MESSAGE_TOO_FEW_RELATED_CARDS:
            text = str_there_are_not_enough_related_cards;
            break;
        case LIST_MESSAGE_CANNOT_MOVE_RELATED_CARDS:
            text = str_cannot_move_all_related_cards;
            break;
        case LIST_MESSAGE_TOO_FEW_CARDS_IN_DECK:
            text = str_there_are_not_enough_cards_in_the_deck_t;
            break;
        case LIST_MESSAGE_CANNOT_CHANGE_CARD_COUNT:
            text = str_you_cannot_change_the_number_of_cards_in;
            break;
        case LIST_MESSAGE_TOO_MANY_LIMITED_CARDS:
            text = str_you_have_too_many_forbidden_limited_card;
            break;
        case LIST_MESSAGE_SELECT_CARD:
            text = str_select_card;
            break;
        case LIST_MESSAGE_SELECT_ANTE:
            text = str_before_duel_select_card_to_ante;
            break;
        default:
            return;
    }
    size = MeasureWrappedText(text, 20, 10, 1);
    DebugPrintf(str_dbgprint_d_n, HIGH_HALF(size));
    DebugPrintf(str_dbgprint2_d_n, (u16)size);
    JustReturnsToo();
    if (HIGH_HALF(size) > 9) flags = 0;
    InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, flags);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    CardListScreen.text_box_shown = 1;
}
