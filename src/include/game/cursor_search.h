#ifndef GAME_CURSOR_SEARCH_H
#define GAME_CURSOR_SEARCH_H

/* moving the duel field's cursor (MoveFieldCursor), also only to cards one may pick (FindValidCursorPlace,
   MoveFieldCursorInMask).
   The macros use the function's locals mask, i, found and old_*, where the cursor was before */

#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"
#include "structs/PointingHand.h"

u32 GetCursorPlace(void);
s32 GetCardAtPlace(u32 place);
s32 LocationMatchesPickMask(s32 location, enum PickMask mask);
u8 ScrollViewToRow(u32 row);

#define ROWS               6 /* the hands are the first and the last */
#define HAND_CARD_ROOM     10
#define HAND_COUNT(player) Duelist[player].hand_count
#define FIRST_CARD(player) DuelFieldState.first_hand_card[player]

static inline s32 CardOrNone(u8 location) {
    s32 card = -1;

    if (location != LOCATION_NONE) card = location;
    return card;
}

#define IS_HAND_CARD_IN_MASK()  LocationMatchesPickMask(GetCardAtPlace(GetCursorPlace()), mask)
#define IS_FIELD_CARD_IN_MASK() LocationMatchesPickMask(CardOrNone(GetCardAtPlace(GetCursorPlace())), mask)

#define FOUND_CARD() \
    {                \
        found = 1;   \
        break;       \
    }

/* from the first card of a hand on */
#define SEARCH_HAND(player)                                         \
    for (i = 0; i < HAND_COUNT(player); i++) {                      \
        DuelFieldState.cursor_hand_card = i;                        \
        if (DuelFieldState.cursor_hand_card > HAND_CARD_ROOM - 1) { \
            FIRST_CARD(player) = i - HAND_CARD_ROOM;                \
            DuelFieldState.cursor_hand_card -= FIRST_CARD(player);  \
        }                                                           \
        if (IS_HAND_CARD_IN_MASK()) FOUND_CARD()                    \
        DuelFieldState.cursor_hand_card = old_hand_card;            \
        FIRST_CARD(player) = old_first_card_##player;               \
    }

/* from the cursor's column on to both sides */
#define SEARCH_FIELD_ROW()                                                           \
    for (i = 0; i <= 4; i++) {                                                       \
        u8 column = DuelFieldState.cursor_column;                                    \
                                                                                     \
        DuelFieldState.cursor_column = column + i;                                   \
        if (DuelFieldState.cursor_column > 8) DuelFieldState.cursor_column -= 9;     \
        if (IS_FIELD_CARD_IN_MASK()) FOUND_CARD()                                    \
        DuelFieldState.cursor_column = column - i;                                   \
        if ((s8)DuelFieldState.cursor_column < 0) DuelFieldState.cursor_column += 9; \
        if (IS_FIELD_CARD_IN_MASK()) FOUND_CARD()                                    \
        DuelFieldState.cursor_column = column;                                       \
    }

#define NEXT_ROW() \
    if (++DuelFieldState.cursor_row > ROWS - 1) DuelFieldState.cursor_row = 0
#define PREVIOUS_ROW() \
    if ((s8)--DuelFieldState.cursor_row < 0) DuelFieldState.cursor_row = ROWS - 1

/* GO_ON is NEXT_ROW or PREVIOUS_ROW */
#define SEARCH_ROWS(GO_ON)                   \
    GO_ON();                                 \
    for (tries = 0; tries < ROWS; tries++) { \
        switch (DuelFieldState.cursor_row) { \
            case 0:                          \
                SEARCH_HAND(0)               \
                break;                       \
            case ROWS - 1:                   \
                SEARCH_HAND(1)               \
                break;                       \
            default:                         \
                SEARCH_FIELD_ROW()           \
                break;                       \
        }                                    \
        if (found) break;                    \
        GO_ON();                             \
    }

/* to the next card of a hand and from the last on to the first; more than HAND_CARD_ROOM cards scroll */
#define SCROLL_HAND_BACK(player)                                      \
    if ((s8)--DuelFieldState.cursor_hand_card < 0) {                  \
        if ((s8)--FIRST_CARD(player) < 0) {                           \
            FIRST_CARD(player) = HAND_COUNT(player) - HAND_CARD_ROOM; \
            DuelFieldState.cursor_hand_card = HAND_CARD_ROOM - 1;     \
        } else DuelFieldState.cursor_hand_card++;                     \
    }
#define STEP_HAND_BACK(player) \
    if ((s8)--DuelFieldState.cursor_hand_card < 0) DuelFieldState.cursor_hand_card = HAND_COUNT(player) - 1;
#define PREVIOUS_HAND_CARD(player)             \
    if (HAND_COUNT(player) > HAND_CARD_ROOM) { \
        SCROLL_HAND_BACK(player)               \
    } else {                                   \
        STEP_HAND_BACK(player)                 \
    }
#define NEXT_HAND_CARD(player)                                                \
    if (HAND_COUNT(player) > HAND_CARD_ROOM) {                                \
        if (++DuelFieldState.cursor_hand_card > HAND_CARD_ROOM - 1) {         \
            if (++FIRST_CARD(player) > HAND_COUNT(player) - HAND_CARD_ROOM) { \
                FIRST_CARD(player) = 0;                                       \
                DuelFieldState.cursor_hand_card = 0;                          \
            } else DuelFieldState.cursor_hand_card--;                         \
        }                                                                     \
    } else if (++DuelFieldState.cursor_hand_card >= HAND_COUNT(player)) {     \
        DuelFieldState.cursor_hand_card = 0;                                  \
    }

/* the removed cards lie at the ends of the middle rows: the player's in column 8, the opponent's in column 0 */
#define PREVIOUS_COLUMN()                                                                 \
    switch (DuelFieldState.cursor_row) {                                                  \
        case 3:                                                                           \
            if ((s8)--DuelFieldState.cursor_column < 0) DuelFieldState.cursor_column = 7; \
            break;                                                                        \
        case 2:                                                                           \
            if (--DuelFieldState.cursor_column == 0) DuelFieldState.cursor_column = 8;    \
            break;                                                                        \
        default:                                                                          \
            if (--DuelFieldState.cursor_column == 0) DuelFieldState.cursor_column = 7;    \
            break;                                                                        \
    }
#define NEXT_COLUMN()                                                                 \
    switch (DuelFieldState.cursor_row) {                                              \
        case 3:                                                                       \
            if (++DuelFieldState.cursor_column > 7) DuelFieldState.cursor_column = 0; \
            break;                                                                    \
        case 2:                                                                       \
            if (++DuelFieldState.cursor_column > 8) DuelFieldState.cursor_column = 1; \
            break;                                                                    \
        default:                                                                      \
            if (++DuelFieldState.cursor_column > 7) DuelFieldState.cursor_column = 1; \
            break;                                                                    \
    }

#define IS_OTHER_HAND_CARD(player)                                                               \
    (DuelFieldState.cursor_row != old_row || DuelFieldState.cursor_hand_card != old_hand_card || \
     FIRST_CARD(player) != old_first_card_##player)
#define IS_OTHER_FIELD_PLACE() \
    (DuelFieldState.cursor_row != old_row || DuelFieldState.cursor_column != old_column)

/* the cursor has moved: the card's info and the pointing hand are to be loaded again */
#define LOAD_CURSOR_AGAIN()                     \
    DuelFieldState.flags &= ~FIELD_INFO_LOADED; \
    if (DuelFieldState.layout == 0) PointingHandLayout0.loaded = 0

#define SCROLL_VIEW_TO_CURSOR()                               \
    if (DuelFieldState.layout == 2) {                         \
        u8 view = ScrollViewToRow(DuelFieldState.cursor_row); \
                                                              \
        if (view != 0) FieldView.view = view;                 \
    }

#endif
