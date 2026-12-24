#include "global.h"
#include "structs/FieldGridCell.h"
#include "game/field.h"

/* the mark of a monster zone that cannot be used */
void DrawClosedZone(s32 player, s32 zone, u16 closed) {
    s32 frame = CARD_FRAME_CLOSED_ZONE;
    s32 position = 3;

    if (zone <= 4)
        DrawFieldCell(field_zone_cells[player][zone].col, field_zone_cells[player][zone].row,
                      (closed & 1) << 7 | (frame & 7) << 4 | position);
}
