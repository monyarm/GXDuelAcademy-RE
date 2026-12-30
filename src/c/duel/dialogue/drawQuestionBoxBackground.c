#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

/* the picture of the whole box, a row of 32 tiles after the other */
#define BACKGROUND_TILE 0x200
typedef enum ObjShape ObjShape32 __attribute__((mode(SI)));

static inline void PutBoxSprite(ObjShape32 shape, u32 x, u32 y_position, u16 tile) {
    AddOamEntry(x | y_position, shape, OBJ_TILE(tile, DuelFieldState.box_priority, 0));
}

/* fills the question box, 224 pixels wide, with sprites as tall as fit */
void DrawQuestionBoxBackground(s32 x, s32 y, u16 height) {
    u8 rest = height / 8;
    u8 size = 8;
    u8 row = 0;
    ObjShape32 shape;

    while (1) {
        u8 count = rest / size;
        s32 i, j;

        for (i = 0; i < count; i++) {
            if (size > 3) {
                for (j = 0; j < 4; j++) {
                    switch (size) {
                        case 8:
                            shape = OBJ_64x64;
                            if (j == 3) shape = OBJ_32x64;
                            break;
                        case 4:
                            shape = OBJ_64x32;
                            if (j == 3) shape = OBJ_32x32;
                            break;
                    }
                    PutBoxSprite(shape, x + j * 64, POSITION(0, y + i * size * 8 + row * 8),
                                 BACKGROUND_TILE + j * 8 + i * size * 32 + row * 32);
                }
            } else {
                for (j = 0; j < 7; j++) {
                    switch (size) {
                        case 2:
                            shape = OBJ_32x16;
                            break;
                        case 1:
                            shape = OBJ_32x8;
                            break;
                    }
                    PutBoxSprite(shape, x + j * 32, POSITION(0, y + i * size * 8 + row * 8),
                                 BACKGROUND_TILE + j * 4 + i * size * 32 + row * 32);
                }
            }
        }
        if (rest <= count * size) break;
        if (count != 0) {
            rest -= count * size;
            row += size;
        }
        size >>= 1;
        if (size == 0) break;
    }
}
