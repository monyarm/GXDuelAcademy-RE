#include "global.h"

void AddOamEntry8bpp(u32 position, u16 shape, u16 tile);

/* draws a picture of 128 x 144 pixels in the middle of the screen, see-through if `blend` */
void DrawCutInPicture(u16 blend) {
    s32 row, column;
    s32 mode = blend != 0 ? 0x400 : 0;

    for (row = 0; row < 5; row++) {
        s32 shape = 0x80;
        if (row == 4) shape = 0x4080;
        for (column = 0; column < 4; column++) {
            if (column == 3) {
                shape = 0x8080;
                if (row == 4) shape = 0x40;
            }
            AddOamEntry8bpp((column * 32 + 64) | (row * 32) << 16, shape | mode, row * 64 + 225 + column * 4);
        }
    }
}
