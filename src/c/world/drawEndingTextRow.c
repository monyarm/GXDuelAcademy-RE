#include "global.h"

/* the screen map of a line of text (30x2 tiles) at a row, or an empty line; and an empty row below */
void DrawEndingTextRow(s32 row, s32 line, u16 blank) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0xF800) + (u16)row * 32;
    u16 tile = line * 60 + 1;
    s32 x, y;

    for (y = 0; y < 2; y++) {
        for (x = 0; x < 30; x++) map[x] = blank ? 0 : tile++;
        row++;
        if (row > 31) {
            map = (u16 *)((u8 *)&VRAM + 0xF800);
            row = 0;
        } else {
            map += 32;
        }
    }
    for (x = 0; x < 30; x++) map[x] = 0;
}
