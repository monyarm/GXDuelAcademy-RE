#include "global.h"
#include "game/gfx.h"

extern const u16 calendar_column_shifts[];

/* draws one of the pictures at a cell of the calendar, those from 20 on wide */
void DrawCalendarPicture(s32 column, s32 row, s32 picture, u16 dimmed) {
    u16 tile = 0x288;
    u16 shift;
    s32 x, y;

    shift = dimmed ? 4 : 7;
    x = column * 13 + 17;
    y = row * 19 + 40;
    if (picture <= 19) tile = picture % 10 + picture / 10 * 32 + tile;
    else tile = (picture - 20) % 5 * 2 + ((picture - 20) / 5 + 2) * 32 + tile;
    AddOamEntry(SCREEN_POSITION(x, y), picture > 19 ? OBJ_16x8 : OBJ_8x8,
                tile + OBJ_TILE(0, 0, calendar_column_shifts[column] + shift) + OBJ_TILE(0, 1, 0));
}
