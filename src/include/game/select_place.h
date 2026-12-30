#ifndef GAME_SELECT_PLACE_H
#define GAME_SELECT_PLACE_H

#include "game/duel.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"

/* puts the field's cursor on a card (`cursor` is what PlaceToCursor returned for it); a hand of more than 10 cards
   scrolls to it */
#define MOVE_CURSOR_TO_CARD(player, zone, cursor)                    \
    if (zone == ZONE_HAND) {                                         \
        DuelFieldState.cursor_row = CURSOR_ROW(cursor);              \
        if (Duelist[player].hand_count > (u32)HAND_CARDS_SHOWN) {    \
            u32 card = CURSOR_COLUMN(cursor);                        \
            u8 first = DuelFieldState.first_hand_card[player];       \
            u8 shown;                                                \
                                                                     \
            if (first > card) {                                      \
                first = card;                                        \
                shown = 0;                                           \
            } else if (first + HAND_CARDS_SHOWN - 1 < (s32)card) {   \
                first = card - (HAND_CARDS_SHOWN - 1);               \
                shown = HAND_CARDS_SHOWN - 1;                        \
            } else {                                                 \
                shown = card - first;                                \
            }                                                        \
            DuelFieldState.first_hand_card[player] = first;          \
            DuelFieldState.cursor_hand_card = shown;                 \
        } else {                                                     \
            DuelFieldState.first_hand_card[player] = 0;              \
            DuelFieldState.cursor_hand_card = CURSOR_COLUMN(cursor); \
        }                                                            \
    } else {                                                         \
        DuelFieldState.cursor_column = CURSOR_COLUMN(cursor);        \
        DuelFieldState.cursor_row = CURSOR_ROW(cursor);              \
    }

#endif
