#include "global.h"
#include "structs/DuelField.h"
#include "structs/FieldGridCell.h"

/* the location at a cell of the duel field's grid, 255 for none */
u32 F_08009D78(u32 column, u32 row) {
    if (column <= 8 && row <= 3) {
        s32 player = field_cell_zones[row][column].player, zone = field_cell_zones[row][column].zone;

        if (player >= 0 && zone >= 0 && zone <= 10) return DUEL_FIELD->select.field[player][zone];
    }
    return 255;
}
