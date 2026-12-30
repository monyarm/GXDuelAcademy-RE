#include "global.h"
#include "game/cursor_search.h"

/* puts the cursor on the next card one may pick, row by row; it stays where it is without one */
void FindValidCursorPlace(enum PickMask mask) {
    u8 old_column = DuelFieldState.cursor_column;
    u8 old_row = DuelFieldState.cursor_row;
    u8 old_hand_card = DuelFieldState.cursor_hand_card;
    u8 old_first_card_0 = FIRST_CARD(0);
    u8 old_first_card_1 = FIRST_CARD(1);
    s32 tries, i;
    s32 found = 0;

    SEARCH_ROWS(NEXT_ROW)
    SCROLL_VIEW_TO_CURSOR()
    if (!found) return;
    switch (DuelFieldState.cursor_row) {
        case 0:
            if (IS_OTHER_HAND_CARD(0)) {
                LOAD_CURSOR_AGAIN();
            }
            break;
        case ROWS - 1:
            if (IS_OTHER_HAND_CARD(1)) {
                LOAD_CURSOR_AGAIN();
            }
            break;
        default:
            if (IS_OTHER_FIELD_PLACE()) {
                LOAD_CURSOR_AGAIN();
            }
            break;
    }
}
