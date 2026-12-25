#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

u8 GetGridCellLocation(s32 column, s32 row);

/* a value of the card on a cell of the field grid, 0 if there is none */
#define DEFINE_GET_GRID_CELL(name, field)                \
    u32 name(s32 column, s32 row) {                      \
        s32 location = GetGridCellLocation(column, row); \
        u32 value;                                       \
                                                         \
        if (location == LOCATION_NONE) value = 0;        \
        else value = LOCATION_CARD(location).field;      \
        return value;                                    \
    }

DEFINE_GET_GRID_CELL(GetGridCellCard, card)
DEFINE_GET_GRID_CELL(IsGridCellInDefensePosition, defense_position)
DEFINE_GET_GRID_CELL(IsGridCellFaceUp, face_up)
