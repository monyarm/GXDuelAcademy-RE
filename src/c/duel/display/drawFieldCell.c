#include "global.h"
#include "structs/DuelFieldState.h"

void DrawFieldCellA(u8 column, u8 row, u8 state);
void DrawFieldCellB(u8 column, u8 row, u8 state);
void DrawFieldCellC(u8 column, u8 row, u8 state);

void DrawFieldCell(u8 column, u8 row, u8 state) {
    switch (DuelFieldState.layout) {
        case 0:
            DrawFieldCellB(column, row, state);
            break;
        case 1:
            DrawFieldCellA(column, row, state);
            break;
        case 2:
            DrawFieldCellC(column, row, state);
            break;
    }
}
