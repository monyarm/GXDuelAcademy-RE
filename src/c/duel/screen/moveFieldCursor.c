#include "global.h"
#include "structs/SysState.h"
#include "game/cursor_search.h"

#define ABS(x) ((x) < 0 ? -(x) : (x))

/* in this layout the removed cards are reached with up and down: they lie between the Graveyard and the Field
   Zone across from it. In the others they lie at the ends of the middle rows */
#define REMOVED_CARDS_BETWEEN_ROWS (DuelFieldState.layout == 2)

#define FIND_LAST_CARD(player, last)                                    \
    if (HAND_COUNT(player) > HAND_CARD_ROOM) last = HAND_CARD_ROOM - 1; \
    else if (HAND_COUNT(player) == 0) last = 0;                         \
    else last = HAND_COUNT(player) - 1

/* from the field into a hand, to the card nearest to the column; the opponent's hand lies the other way round */
#define ENTER_HAND_0()                                                                         \
    switch (DuelFieldState.cursor_column) {                                                    \
        case 1:                                                                                \
            DuelFieldState.cursor_hand_card = 0;                                               \
            break;                                                                             \
        case 7:                                                                                \
            DuelFieldState.cursor_hand_card = last_0;                                          \
            break;                                                                             \
        default:                                                                               \
            DuelFieldState.cursor_hand_card = (DuelFieldState.cursor_column - 1) * last_0 / 5; \
            break;                                                                             \
    }
#define ENTER_HAND_1()                                                                                  \
    switch (DuelFieldState.cursor_column) {                                                             \
        case 1:                                                                                         \
            DuelFieldState.cursor_hand_card = last_1;                                                   \
            break;                                                                                      \
        case 7:                                                                                         \
            DuelFieldState.cursor_hand_card = 0;                                                        \
            break;                                                                                      \
        default:                                                                                        \
            DuelFieldState.cursor_hand_card = last_1 - (DuelFieldState.cursor_column - 1) * last_1 / 5; \
            break;                                                                                      \
    }

/* from one hand into the other, to the card on the other side */
#define CARD_ACROSS(from, to)                                 \
    for (i = 0; DuelFieldState.cursor_hand_card >= edge; i++) \
        edge = (last_##from + 1) * (i + 1) / (last_##to + 1); \
    DuelFieldState.cursor_hand_card = ABS(i - 1 - last_##to);

/* moves the cursor over the whole field by the pressed keys */
void MoveFieldCursor(void) {
    u8 last_0, last_1; /* the last card shown of each hand */
    u8 edge = 0;
    u16 keys = SysState.keys_pressed;
    s32 i;

    FIND_LAST_CARD(0, last_0);
    FIND_LAST_CARD(1, last_1);
    if (DuelFieldState.flags & FIELD_CURSOR_IN_MASK) {
        DuelFieldState.flags &= ~FIELD_CURSOR_IN_MASK;
        PointingHandLayout0.loaded = 0;
    }
    if (keys & KEY_UP) {
        if (DuelFieldState.cursor_row > 0 && DuelFieldState.cursor_row < ROWS - 1) {
            u8 row = DuelFieldState.cursor_row + 1;

            switch (row) {
                case ROWS - 1:
                    if (HAND_COUNT(1) != 0) {
                        DuelFieldState.cursor_row = ROWS - 1;
                        ENTER_HAND_1()
                    } else if (HAND_COUNT(0) != 0) {
                        DuelFieldState.cursor_row = 0;
                        ENTER_HAND_0()
                    } else DuelFieldState.cursor_row = 1;
                    break;
                case 3:
                    DuelFieldState.cursor_row = 3;
                    switch (DuelFieldState.cursor_column) {
                        case 8:
                            DuelFieldState.cursor_column = 7;
                            break;
                        case 7:
                            if (REMOVED_CARDS_BETWEEN_ROWS) {
                                DuelFieldState.cursor_row = 2;
                                DuelFieldState.cursor_column = 8;
                            }
                            break;
                        case 1:
                            if (REMOVED_CARDS_BETWEEN_ROWS) DuelFieldState.cursor_column = 0;
                            break;
                    }
                    break;
                case 4:
                    DuelFieldState.cursor_row = 4;
                    if (DuelFieldState.cursor_column == 0) {
                        DuelFieldState.cursor_column = 1;
                        if (REMOVED_CARDS_BETWEEN_ROWS) DuelFieldState.cursor_row = 3;
                    }
                    break;
                default:
                    DuelFieldState.cursor_row = row;
                    break;
            }
        } else if (HAND_COUNT(0) != 0 && DuelFieldState.cursor_row == ROWS - 1) {
            DuelFieldState.cursor_row = 0;
            CARD_ACROSS(1, 0)
        } else {
            DuelFieldState.cursor_row = 1;
            DuelFieldState.cursor_column = (DuelFieldState.cursor_hand_card * 5 + last_0) / last_0;
            if (DuelFieldState.cursor_column == 0) DuelFieldState.cursor_column++;
            if (DuelFieldState.cursor_column > 7) DuelFieldState.cursor_column = 7;
        }
    }
    if (keys & KEY_DOWN) {
        if (DuelFieldState.cursor_row > 0 && DuelFieldState.cursor_row < ROWS - 1) {
            s8 row = DuelFieldState.cursor_row - 1;

            switch (row) {
                case 0:
                    if (HAND_COUNT(0) != 0) {
                        DuelFieldState.cursor_row = 0;
                        ENTER_HAND_0()
                    } else if (HAND_COUNT(1) != 0) {
                        DuelFieldState.cursor_row = ROWS - 1;
                        ENTER_HAND_1()
                    } else DuelFieldState.cursor_row = 4;
                    break;
                case 2:
                    DuelFieldState.cursor_row = 2;
                    switch (DuelFieldState.cursor_column) {
                        case 0:
                            DuelFieldState.cursor_column = 1;
                            break;
                        case 1:
                            if (REMOVED_CARDS_BETWEEN_ROWS) {
                                DuelFieldState.cursor_row = 3;
                                DuelFieldState.cursor_column = 0;
                            }
                            break;
                        case 7:
                            if (REMOVED_CARDS_BETWEEN_ROWS) DuelFieldState.cursor_column = 8;
                            break;
                    }
                    break;
                case 1:
                    DuelFieldState.cursor_row = 1;
                    if (DuelFieldState.cursor_column == 8) {
                        DuelFieldState.cursor_column = 7;
                        if (REMOVED_CARDS_BETWEEN_ROWS) DuelFieldState.cursor_row = 2;
                    }
                    break;
                default:
                    DuelFieldState.cursor_row = row;
                    break;
            }
        } else if (HAND_COUNT(1) != 0 && DuelFieldState.cursor_row == 0) {
            DuelFieldState.cursor_row = ROWS - 1;
            CARD_ACROSS(0, 1)
        } else {
            DuelFieldState.cursor_row = 4;
            DuelFieldState.cursor_column = (last_1 * 6 - DuelFieldState.cursor_hand_card * 5) / last_1;
            if (DuelFieldState.cursor_column == 0) DuelFieldState.cursor_column++;
        }
    }
    if (keys & KEY_LEFT) {
        if (DuelFieldState.cursor_row > 0 && DuelFieldState.cursor_row < ROWS - 1) {
            s8 column = DuelFieldState.cursor_column - 1;

            if (REMOVED_CARDS_BETWEEN_ROWS) {
                switch (column) {
                    case -1:
                        DuelFieldState.cursor_column = 8;
                        DuelFieldState.cursor_row = 2;
                        break;
                    case 0:
                        DuelFieldState.cursor_column = 7;
                        break;
                    case 7:
                        DuelFieldState.cursor_column = 6;
                        break;
                    default:
                        DuelFieldState.cursor_column = column;
                        break;
                }
            } else {
                switch (column) {
                    default:
                        DuelFieldState.cursor_column = column;
                        break;
                    case -1:
                        DuelFieldState.cursor_column = 7;
                        break;
                    case 0:
                        if (DuelFieldState.cursor_row == 2) DuelFieldState.cursor_column = 8;
                        else if (DuelFieldState.cursor_row == 3) DuelFieldState.cursor_column = 0;
                        else DuelFieldState.cursor_column = 7;
                        break;
                }
            }
        } else {
            switch (DuelFieldState.cursor_row) {
                case 0:
                    if (HAND_COUNT(0) > HAND_CARD_ROOM) {
                        SCROLL_HAND_BACK(0)
                    } else if (HAND_COUNT(0) == 0) {
                        DuelFieldState.cursor_hand_card = 0;
                        DuelFieldState.cursor_column = 2;
                        DuelFieldState.cursor_row = 1;
                    } else {
                        STEP_HAND_BACK(0)
                    }
                    break;
                case ROWS - 1:
                    NEXT_HAND_CARD(1)
                    break;
            }
        }
    }
    if (keys & KEY_RIGHT) {
        if (DuelFieldState.cursor_row > 0 && DuelFieldState.cursor_row < ROWS - 1) {
            u8 column = DuelFieldState.cursor_column + 1;

            if (REMOVED_CARDS_BETWEEN_ROWS) {
                switch (column) {
                    case 9:
                        column = 0;
                        DuelFieldState.cursor_row = 3;
                        DuelFieldState.cursor_column = column;
                        break;
                    case 1:
                        DuelFieldState.cursor_column = 2;
                        break;
                    case 8:
                        DuelFieldState.cursor_column = 1;
                        break;
                    default:
                        DuelFieldState.cursor_column = column;
                        break;
                }
            } else {
                switch (column) {
                    case 9:
                        DuelFieldState.cursor_column = 1;
                        break;
                    case 8:
                        if (DuelFieldState.cursor_row == 2) DuelFieldState.cursor_column = 8;
                        else if (DuelFieldState.cursor_row == 3) DuelFieldState.cursor_column = 0;
                        else DuelFieldState.cursor_column = 1;
                        break;
                    default:
                        DuelFieldState.cursor_column = column;
                        break;
                }
            }
        } else {
            switch (DuelFieldState.cursor_row) {
                case 0:
                    NEXT_HAND_CARD(0)
                    break;
                case ROWS - 1:
                    if (HAND_COUNT(1) > HAND_CARD_ROOM) {
                        SCROLL_HAND_BACK(1)
                    } else if (HAND_COUNT(1) == 0) {
                        DuelFieldState.cursor_hand_card = 0;
                        DuelFieldState.cursor_column = 6;
                        DuelFieldState.cursor_row = 4;
                    } else {
                        STEP_HAND_BACK(1)
                    }
                    break;
            }
        }
    }
    SCROLL_VIEW_TO_CURSOR()
    if (keys & KEY_DIR) {
        LOAD_CURSOR_AGAIN();
    }
}
