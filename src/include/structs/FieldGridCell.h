#ifndef FIELD_GRID_CELL_H
#define FIELD_GRID_CELL_H

/* Duel-field zone to field-grid cell, [player][15 zones] (ROM field_zone_cells; field_grid.json) */
struct FieldGridCell
{
    s32 col;
    s32 row;
};
ASSERT_SIZE(FieldGridCell, 0x8);

/* Field-grid cell back to zone, [4][9] (ROM field_cell_zones; field_grid.json) */
struct FieldGridZone
{
    s32 zone;
    s32 player;
};
ASSERT_SIZE(FieldGridZone, 0x8);

extern const struct FieldGridCell field_zone_cells[2][15];
extern const struct FieldGridZone field_cell_zones[4][9];

#endif
