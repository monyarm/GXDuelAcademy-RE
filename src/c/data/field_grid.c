#include "global.h"
#include "structs/FieldGridCell.h"

/* column and row of the zones: 5 monster, 5 Spell/Trap, Field, Fusion Deck, Deck, Graveyard, removed */
const struct FieldGridCell field_zone_cells[2][15] = {
    {{2, 1},
     {3, 1},
     {4, 1},
     {5, 1},
     {6, 1},
     {2, 0},
     {3, 0},
     {4, 0},
     {5, 0},
     {6, 0},
     {1, 1},
     {1, 0},
     {7, 0},
     {7, 1},
     {8, 1}},
    {{6, 2},
     {5, 2},
     {4, 2},
     {3, 2},
     {2, 2},
     {6, 3},
     {5, 3},
     {4, 3},
     {3, 3},
     {2, 3},
     {7, 2},
     {7, 3},
     {1, 3},
     {1, 2},
     {0, 2}},
};

/* the way back: zone and player of a cell, -1 where there is none */
const struct FieldGridZone field_cell_zones[4][9] = {
    {{-1, -1}, {11, 0}, {5, 0}, {6, 0}, {7, 0}, {8, 0}, {9, 0}, {12, 0}, {-1, -1}},
    {{-1, -1}, {10, 0}, {0, 0}, {1, 0}, {2, 0}, {3, 0}, {4, 0}, {13, 0}, {14, 0}},
    {{14, -1}, {13, 1}, {4, 1}, {3, 1}, {2, 1}, {1, 1}, {0, 1}, {10, 1}, {-1, -1}},
    {{-1, -1}, {12, 1}, {9, 1}, {8, 1}, {7, 1}, {6, 1}, {5, 1}, {11, 1}, {-1, -1}},
};
