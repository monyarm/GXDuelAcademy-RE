#include "global.h"
#include "game/picture_8bpp.h"

/* a tile has 32 pairs of pixels, 4 in each row, and one of 256 colors 16 bytes in a pair of rows */
#define TILE_PAIRS    32
#define ENDS_ROW(i)   ((i) % 4 == 3)
#define CELL_FLIPS(e) (((e) & 0xC00) >> 10)

/* `source`: two pixels of 4 bits, as two of 8 bits whose colors begin at `color`; color 0 stays clear */
#define READ_PAIR                                        \
    u16 pair = 0;                                        \
    u8 pixels = *source;                                 \
    u8 right = pixels & 0xF0;                            \
                                                         \
    if (right) pair = (RIGHT_PIXEL(right) + color) << 8; \
    if (LEFT_PIXEL(pixels)) pair |= LEFT_PIXEL(pixels) + color

#define SWAPPED(pair) (HIGH_BYTE(pair) | (u8)(pair) << 8)

/* a card frame of 16 colors (its format: LoadPicture4bppAs8bpp) as OBJ tiles of 256 colors, the first being `tile`;
   the tiles its cells flip are flipped here */
void LoadCardFrameScene(u16 color, u16 tile, const u16 *scene) {
    const u16 *tile_count = (const u16 *)((const u8 *)scene + (scene[0] * 2 + 8));
    const u8 *tiles = (const u8 *)scene + (scene[0] * 2 + 16);
    u8 *out = OBJ_TILE_ADDRESS(tile);
    const u16 *cell_count = (const u16 *)(tiles + *tile_count * 32);
    const u16 *cells = cell_count + 4;
    s32 i, j, k;

    LoadDataInWordChuncks((u16 *)&OBJ_PLTT + color, scene + 4, scene[0] * 2);
    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u32 x = CELL_COLUMN(at);
        u16 y = at >> 8;
        const u8 *source = tiles + (entry & 0x3FF) * 32;
        u16 flips = CELL_FLIPS(entry);

        x *= 64;
        y *= 32 * 32;
        switch (flips) {
            case 0:
                for (j = 0; j < TILE_PAIRS; j++) {
                    READ_PAIR;
                    ((u16 *)(out + x + y))[j] = pair;
                    source++;
                }
                break;
            case 1: /* left and right */
                k = 6;
                for (j = 0; j < TILE_PAIRS; j++) {
                    READ_PAIR;
                    *(u16 *)(out + x + y + k - j * 2) = SWAPPED(pair);
                    source++;
                    if (ENDS_ROW(j)) k += 16;
                }
                break;
            case 2: /* top and bottom */
                k = 7 * 8;
                for (j = 0; j < TILE_PAIRS; j++) {
                    READ_PAIR;
                    *(u16 *)(out + x + y + k + j * 2) = pair;
                    source++;
                    if (ENDS_ROW(j)) k -= 16;
                }
                break;
            case 3:
                for (j = TILE_PAIRS - 1; j >= 0; j--) {
                    READ_PAIR;
                    ((u16 *)(out + x + y))[j] = SWAPPED(pair);
                    source++;
                }
                break;
        }
    }
}
