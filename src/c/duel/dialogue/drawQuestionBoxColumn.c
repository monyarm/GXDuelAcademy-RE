#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

#define SHAPE_BY_WIDTH(wide, middle, narrow) \
    switch (width) {                         \
        case 4:                              \
            shape = wide;                    \
            break;                           \
        case 2:                              \
            shape = middle;                  \
            break;                           \
        case 1:                              \
            shape = narrow;                  \
            break;                           \
    }

typedef enum ObjShape ObjShape32 __attribute__((mode(SI)));

/* draws a column of the question box, 1, 2 or 4 tiles wide, with sprites as tall as fit; the first starts at the box's
   upper edge, the last ends at the lower one */
void DrawQuestionBoxColumn(u16 x, u16 y, u8 width, u8 height, u16 tile) {
    u8 rest = height / 8;
    u8 size = 4;
    u8 row = 0;
    ObjShape32 shape;

    while (1) {
        u8 count = rest / size;
        s32 i;

        for (i = 0; i < count; i++) {
            u16 place;
            s32 next;

            if (row == 0) {
                place = tile;
                next = size;
            } else {
                u8 rows = height / 8;

                next = row + size;
                if (next == rows) place = tile + (DuelFieldState.box_rows - (size - 2) << 5);
                else place = tile + 32;
            }

            switch (size) {
                case 4:
                    SHAPE_BY_WIDTH(OBJ_32x32, OBJ_16x32, OBJ_8x32);
                    break;
                case 2:
                    SHAPE_BY_WIDTH(OBJ_32x16, OBJ_16x16, OBJ_8x16);
                    break;
                case 1:
                    SHAPE_BY_WIDTH(OBJ_32x8, OBJ_16x8, OBJ_8x8);
                    break;
            }
            AddOamEntry(POSITION(x, y), shape, place);
            y += size * 8;
            row = next;
        }
        if (rest <= count * size) break;
        rest -= count * size;
        size >>= 1;
        if (size == 0) break;
    }
}
