#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/field.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "structs/PointingHand.h"

/* what DUEL_SCREEN_SELECT is given: the place in the high halfword */
#define PARAM_PLACE() (DuelState.screen_param >> 16)

/* puts the cursor on a card; a hand of more than 10 cards scrolls to it */
void RunSelectScreen(void) {
    u8 at = PARAM_PLACE();
    u8 player = LOCATION_PLAYER(at);
    u8 zone = LOCATION_SLOT(at);
    u32 index = PLACE_INDEX((u16)PARAM_PLACE());
    u16 place = (u8)LOCATION(player, zone) | index << 8;
    u16 cursor;

    GetCardAtPlace(place);
    cursor = PlaceToCursor(place);
    if (zone == ZONE_HAND) {
        DuelFieldState.cursor_row = CURSOR_ROW(cursor);
        if (Duelist[player].hand_count > (u32)HAND_CARDS_SHOWN) {
            u32 card = CURSOR_COLUMN(cursor);
            u8 first = DuelFieldState.first_hand_card[player];
            u8 shown;

            if (first > card) {
                first = card;
                shown = 0;
            } else if (first + HAND_CARDS_SHOWN - 1 < (s32)card) {
                first = card - (HAND_CARDS_SHOWN - 1);
                shown = HAND_CARDS_SHOWN - 1;
            } else {
                shown = card - first;
            }
            DuelFieldState.first_hand_card[player] = first;
            DuelFieldState.cursor_hand_card = shown;
        } else {
            DuelFieldState.first_hand_card[player] = 0;
            DuelFieldState.cursor_hand_card = CURSOR_COLUMN(cursor);
        }
    } else {
        DuelFieldState.cursor_column = CURSOR_COLUMN(cursor);
        DuelFieldState.cursor_row = CURSOR_ROW(cursor);
    }
    if (DuelFieldState.layout == 0) PointingHandLayout0.loaded = 0;
    if (!FieldView.moving) {
        DuelFieldState.flags &= ~FIELD_INFO_LOADED;
        DuelState.screen_running = 0;
    }
}
