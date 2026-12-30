#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "gba/gba_bits.h"
#include "video.h"

#define SIZE      (radius + radius) /* of the picture, in pixels */
#define TILES     (radius * 2 / 8)  /* the same in tiles */
#define PIXELS(x) (pixels[at + (x)] & 15) | (pixels[at + (x) + 1] & 15) << 4

u16 GetAngle(s32 x, s32 y);

/* a circle in the top left corner of the screen with a piece for each value, in its own color (up to 6);
   nothing calls it */
void DrawPieChart(u16 count, u16 *values, u16 radius) {
    u16 total;
    u8 pixels[radius * radius * 4];
    u8 tiles[radius * radius * 2];
    s32 i, y, x;
    u8 *out;
    u16 *to;
    u16 sum;

    total = 0;
    for (y = 0; y < count; y++) total += values[y];
    for (y = 0; y < SIZE; y++) {
        s32 dy = y - radius;

        for (x = 0; x < SIZE; x++) {
            s32 dx = x - radius;
            u16 angle = GetAngle(dx, dy);

            pixels[x + y * SIZE] = 0;
            if (radius * radius >= dx * dx + dy * dy) {
                sum = 0;
                for (i = 0; i < count; i++) {
                    sum += values[i];
                    if (angle < sum * 128 / total) {
                        pixels[x + y * SIZE] = i + 1;
                        break;
                    }
                }
            }
        }
    }

    out = tiles;
    for (y = 0; y < TILES; y++)
        for (x = 0; x < TILES; x++)
            for (i = 0; i < 8; i++) {
                s32 at = (y * 8 + i) * SIZE + x * 8;

                *out++ = PIXELS(0);
                *out++ = PIXELS(2);
                *out++ = PIXELS(4);
                *out++ = PIXELS(6);
            }
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 1), tiles, radius * radius * 2);

    to = BG_MAP(0);
    sum = 1;                     /* now the tile */
    FastClearMemory(out, 0x800); /* sic: the map was meant, this is the stack behind the tiles */
    for (y = 0; y < TILES; y++) {
        for (x = 0; x < TILES; x++) *to++ = sum++;
        to += BG_MAP_WIDTH - TILES;
    }
    REG_DISPCNT = DISPCNT_BG0;
    to = (u16 *)PLTT;
    to[1] = RGB(27, 28, 7);
    to[2] = RGB(30, 19, 0);
    to[3] = RGB(23, 1, 31);
    to[4] = RGB(3, 15, 30);
    to[5] = RGB(10, 31, 2);
    to[6] = RGB(31, 3, 27);
}
