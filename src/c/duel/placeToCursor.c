#include "global.h"
#include "game/field.h"
#include "structs/CardStats.h"

#define CURSOR(row, column) ((column) | (row) << 8)

u16 PlaceToCursor(u16 place) {
    u32 player = LOCATION_PLAYER((u8)place);
    enum Zone zone = LOCATION_SLOT((u8)place);
    u32 index = LOCATION_SLOT(PLACE_INDEX(place));
    u16 cursor;

    switch (zone) {
        case ZONE_MONSTER:
            if (player == 0) {
                cursor = CURSOR(2, index + 2);
            } else {
                cursor = CURSOR(3, (u8)(6 - index));
            }
            break;
        case ZONE_SPELL_TRAP:
            if (player == 0) {
                cursor = CURSOR(1, index + 2);
            } else {
                cursor = CURSOR(4, (u8)(6 - index));
            }
            break;
        case ZONE_FIELD:
            if (player == 0) {
                cursor = CURSOR(2, 1);
            } else {
                cursor = CURSOR(3, 7);
            }
            break;
        case ZONE_FUSION_DECK:
            if (player == 0) {
                cursor = CURSOR(1, 1);
            } else {
                cursor = CURSOR(4, 7);
            }
            break;
        case ZONE_DECK:
            if (player == 0) {
                cursor = CURSOR(1, 7);
            } else {
                cursor = CURSOR(4, 1);
            }
            break;
        case ZONE_GRAVEYARD:
            if (player == 0) {
                cursor = CURSOR(2, 7);
            } else {
                cursor = CURSOR(3, 1);
            }
            break;
        case ZONE_REMOVED:
            if (player == 0) {
                cursor = CURSOR(2, 8);
            } else {
                cursor = CURSOR(3, 0);
            }
            break;
        case ZONE_HAND:
            if (player == 0) {
                cursor = CURSOR(0, index);
            } else {
                cursor = CURSOR(5, index);
            }
            break;
        default:
            cursor = 0;
            break;
    }
    return cursor;
}
