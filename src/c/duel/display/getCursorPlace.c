#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "game/field.h"

/* FIELD_PLACE with an index that is computed */
static inline u16 Place(u32 player, enum Zone zone, u8 index) {
    return PLACE(player, zone, index);
}

/* the place on the duel field the cursor is at (the reverse of PlaceToCursor); 0xFFFF where there is none */
u16 GetCursorPlace(void) {
    u16 place;

    switch (DuelFieldState.cursor_row) {
        case 0:
            if (Duelist[0].hand_count < 10u)
                place = FIELD_PLACE(0, ZONE_HAND, DuelFieldState.cursor_hand_card);
            else
                place =
                    Place(0, ZONE_HAND, DuelFieldState.cursor_hand_card + DuelFieldState.first_hand_card[0]);
            return place;
        case 1:
            switch (DuelFieldState.cursor_column) {
                case 1:
                    return Place(0, ZONE_FUSION_DECK, 0);
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                    return Place(0, ZONE_SPELL_TRAP, DuelFieldState.cursor_column - 2);
                case 7:
                    return Place(0, ZONE_DECK, 0);
            }
            break;
        case 2:
            switch (DuelFieldState.cursor_column) {
                case 1:
                    return Place(0, ZONE_FIELD, 0);
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                    return Place(0, ZONE_MONSTER, DuelFieldState.cursor_column - 2);
                case 7:
                    return Place(0, ZONE_GRAVEYARD, 0);
                case 8:
                    return Place(0, ZONE_REMOVED, 0);
            }
            break;
        case 3:
            switch (DuelFieldState.cursor_column) {
                case 0:
                    return Place(1, ZONE_REMOVED, 0);
                case 1:
                    return Place(1, ZONE_GRAVEYARD, 0);
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                    return FIELD_PLACE(1, ZONE_MONSTER, (u8)(6 - DuelFieldState.cursor_column));
                case 7:
                    return Place(1, ZONE_FIELD, 0);
            }
            break;
        case 4:
            switch (DuelFieldState.cursor_column) {
                case 1:
                    return Place(1, ZONE_DECK, 0);
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                    return Place(1, ZONE_SPELL_TRAP, 6 - DuelFieldState.cursor_column);
                case 7:
                    return Place(1, ZONE_FUSION_DECK, 0);
            }
            break;
        case 5:
            if (Duelist[1].hand_count < 10u)
                place = FIELD_PLACE(1, ZONE_HAND, DuelFieldState.cursor_hand_card);
            else
                place =
                    Place(1, ZONE_HAND, DuelFieldState.cursor_hand_card + DuelFieldState.first_hand_card[1]);
            return place;
    }
    return 0xFFFF;
}
