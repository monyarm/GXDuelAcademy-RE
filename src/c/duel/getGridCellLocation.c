#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/FieldGridCell.h"

/* LOCATION_NONE without one */
u32 GetGridCellLocation(u32 column, u32 row) {
    if (column <= 8 && row <= 3) {
        s32 player = field_cell_zones[row][column].player, zone = field_cell_zones[row][column].zone;

        if (player >= 0 && zone >= 0 && zone <= 10) return DUEL_FIELD->select.field[player][zone];
    }
    return LOCATION_NONE;
}
