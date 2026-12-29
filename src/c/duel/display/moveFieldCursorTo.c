#include "global.h"
#include "game/field.h"
#include "game/hand_places.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"
#include "structs/PointingHand.h"

u8 ScrollViewToRow(u32 row);

/* puts the duel field's cursor on a field place; in a hand of more than 10 cards the ones shown move with it */
void MoveFieldCursorTo(u16 place) {
    u32 player = PLACE_PLAYER(place);
    enum Zone zone = LOCATION_SLOT((u8)place);
    s32 index = LOCATION_SLOT(PLACE_INDEX(place));
    u8 column, row;

    switch (zone) {
        case ZONE_HAND:
            column = 0;
            row = player << 2 | player;
            if (Duelist[player].hand_count < 10u) DuelFieldState.cursor_hand_card = index;
            else if (index <= 9u) {
                DuelFieldState.cursor_hand_card = index;
                DuelFieldState.first_hand_card[player] = 0;
            } else if (index > 10u && index < Duelist[player].hand_count - 10) {
                DuelFieldState.cursor_hand_card = 0;
                DuelFieldState.first_hand_card[player] = index;
            } else {
                DuelFieldState.cursor_hand_card = index + 10 - Duelist[player].hand_count;
                DuelFieldState.first_hand_card[player] = Duelist[player].hand_count - 10;
            }
            break;
        case ZONE_DECK:
            if (player == 0) {
                column = 7;
                row = 1;
            } else {
                column = 1;
                row = 4;
            }
            break;
        case ZONE_GRAVEYARD:
            if (player == 0) {
                column = 7;
                row = 2;
            } else {
                column = 1;
                row = 3;
            }
            break;
        case ZONE_REMOVED:
            if (player == 0) {
                column = 8;
                row = 2;
            } else {
                column = 0;
                row = 3;
            }
            break;
        case ZONE_FUSION_DECK:
            if (player == 0) {
                column = 1;
                row = 1;
            } else {
                column = 7;
                row = 4;
            }
            break;
        case ZONE_FIELD:
            if (player == 0) {
                column = 1;
                row = 2;
            } else {
                column = 7;
                row = 3;
            }
            break;
        case ZONE_SPELL_TRAP:
            if (player == 0) {
                column = index + 2;
                row = 1;
            } else {
                column = 6 - index;
                row = 4;
            }
            break;
        case ZONE_MONSTER:
            if (player == 0) {
                column = index + 2;
                row = 2;
            } else {
                column = 6 - index;
                row = 3;
            }
            break;
        default:
            return;
    }
    DuelFieldState.cursor_column = column;
    DuelFieldState.cursor_row = row;
    if (DuelFieldState.layout == 2) {
        u8 view = ScrollViewToRow(DuelFieldState.cursor_row);
        if (view) FieldView.view = view;
    }
    if (DuelFieldState.layout == 0) PointingHandLayout0.loaded = 0;
    DuelFieldState.flags &= ~FIELD_INFO_LOADED;
}
