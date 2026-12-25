#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/field.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "structs/PointingHand.h"

/* puts the cursor on a card; a hand of more than 10 cards scrolls to it */
void RunSelectScreen(void) {
    u8 at = DuelState.screen_param >> 16;
    u8 player = LOCATION_PLAYER(at);
    u8 zone = LOCATION_SLOT(at);
    u32 index = (u16)(DuelState.screen_param >> 16) >> 8;
    u16 place = (u8)LOCATION(player, zone) | index << 8;
    u16 cursor;

    GetCardAtPlace(place);
    cursor = PlaceToCursor(place);
    if (zone == ZONE_HAND) {
        DuelFieldState.cursor_row = CURSOR_ROW(cursor);
        if (Duelist[player].hand_count > 10u) {
            u32 card = CURSOR_COLUMN(cursor);
            u8 first = DuelFieldState.first_hand_card[player];
            u8 shown;

            if (first > card) {
                first = card;
                shown = 0;
            } else if (first + 9 < (s32)card) {
                first = card - 9;
                shown = 9;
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
