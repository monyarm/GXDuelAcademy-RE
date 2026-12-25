#include "global.h"
#include "game/gfx.h"

static inline u16 *Cell(u32 x, u16 y) {
    return BG_MAP_CELL(2, 0, 0) + y * 32 + x;
}

/* the moving pattern behind the text: 4 pictures of a tile */
void DrawBioPattern(u16 frame) {
    u32 tile = frame & 3;
    s32 row, column;

    for (row = 0; row <= 8; row++) {
        u16 *cell = Cell(2, row + 4);

        for (column = 0; column <= 10; column++) *cell++ = tile + 0x25B;
    }
}
