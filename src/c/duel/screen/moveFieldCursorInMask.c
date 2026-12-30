#include "global.h"
#include "structs/SysState.h"
#include "game/cursor_search.h"

void FindValidCursorPlace(enum PickMask mask);

#define SEARCH_HAND_SIDEWAYS(player, STEP_CARD)      \
    hand_card = DuelFieldState.cursor_hand_card;     \
    first_card = FIRST_CARD(player);                 \
    for (i = 0; i < HAND_COUNT(player); i++) {       \
        STEP_CARD(player)                            \
        if (IS_HAND_CARD_IN_MASK()) FOUND_CARD()     \
    }                                                \
    if (!found) {                                    \
        DuelFieldState.cursor_hand_card = hand_card; \
        FIRST_CARD(player) = first_card;             \
    }

/* the opponent's hand is seen from the other side, so its cards are stepped through the other way round */
#define SEARCH_SIDEWAYS(STEP_CARD, STEP_OPPONENT_CARD, STEP_COLUMN) \
    for (tries = 0; tries < ROWS; tries++) {                        \
        switch (DuelFieldState.cursor_row) {                        \
            case 0:                                                 \
                SEARCH_HAND_SIDEWAYS(0, STEP_CARD)                  \
                break;                                              \
            case ROWS - 1:                                          \
                SEARCH_HAND_SIDEWAYS(1, STEP_OPPONENT_CARD)         \
                break;                                              \
            default:                                                \
                STEP_COLUMN()                                       \
                for (i = 0; i <= 8; i++) {                          \
                    if (IS_FIELD_CARD_IN_MASK()) FOUND_CARD()       \
                    STEP_COLUMN()                                   \
                }                                                   \
                break;                                              \
        }                                                           \
        if (found) break;                                           \
        NEXT_ROW();                                                 \
    }

/* moves the cursor by the pressed keys, but only on to cards one may pick */
void MoveFieldCursorInMask(enum PickMask mask) {
    u16 keys = SysState.keys_pressed;
    u8 old_column = DuelFieldState.cursor_column;
    u8 old_row = DuelFieldState.cursor_row;
    u8 old_hand_card = DuelFieldState.cursor_hand_card;
    u8 old_first_card_0 = FIRST_CARD(0);
    u8 old_first_card_1 = FIRST_CARD(1);
    s32 location = GetCardAtPlace(GetCursorPlace());
    s32 tries, i;
    s32 found = 0;

    DuelFieldState.flags |= FIELD_CURSOR_IN_MASK;
    if (!LocationMatchesPickMask(location == LOCATION_NONE ? -1 : location, mask)) {
        FindValidCursorPlace(mask);
        return;
    }
    if (keys & KEY_UP) {
        SEARCH_ROWS(NEXT_ROW)
    }
    if (keys & KEY_DOWN) {
        SEARCH_ROWS(PREVIOUS_ROW)
    }
    if (keys & KEY_LEFT) {
        u8 hand_card, first_card;

        SEARCH_SIDEWAYS(PREVIOUS_HAND_CARD, NEXT_HAND_CARD, PREVIOUS_COLUMN)
    }
    if (keys & KEY_RIGHT) {
        u8 hand_card, first_card;

        SEARCH_SIDEWAYS(NEXT_HAND_CARD, PREVIOUS_HAND_CARD, NEXT_COLUMN)
    }
    switch (DuelFieldState.cursor_row) {
        case 0:
            if (found && IS_OTHER_HAND_CARD(0)) {
                LOAD_CURSOR_AGAIN();
            }
            break;
        case ROWS - 1:
            if (found && IS_OTHER_HAND_CARD(1)) {
                LOAD_CURSOR_AGAIN();
            }
            break;
        default:
            if (found && IS_OTHER_FIELD_PLACE()) {
                LOAD_CURSOR_AGAIN();
            }
            break;
    }
    SCROLL_VIEW_TO_CURSOR()
}
