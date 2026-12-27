#include "global.h"
#include "game/clamp.h"
#include "game/room.h"

void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);

#define FULL_WIDTH  SCREEN_TILE_WIDTH
#define FULL_HEIGHT 9
#define MAP_WIDTH   BG_MAP_WIDTH

/* a row of the window: the left half of the full window's, its middle tile if the width is odd and its
   right half; then both go on to the next row */
#define COPY_WINDOW_ROW()                                         \
    {                                                             \
        u32 size = width * sizeof(u16);                           \
        CopyData(map, full, size / 2);                            \
        full += FULL_WIDTH / 2;                                   \
        map += width / 2;                                         \
        if (width & 1) *map++ = *full++;                          \
        full += (FULL_WIDTH - width) / 2;                         \
        CopyData(map, full, size / 2);                            \
        full += MAP_WIDTH - FULL_WIDTH + width / 2 - (width & 1); \
        map += MAP_WIDTH - width / 2 - (width & 1);               \
    }

/* size: WINDOW_SIZE; a smaller window is put together from the corners of the full one (LoadMessageWindow),
   which waits below the screen. clear: empties the window's place instead */
void DrawMessageWindow(u32 size, u16 clear) {
    u32 width = CLAMP((u16)size, 0, FULL_WIDTH);
    u32 height = CLAMP((u16)HIGH_HALF(size), 0, FULL_HEIGHT);
    u16 *map;
    const u16 *full;
    u32 y, left;

    width &= ~1;
    height |= 1;
    left = (FULL_WIDTH - width) / 2;
    map = BG_MAP_CELL(30, left, (FULL_HEIGHT - height) / 2 + 11);
    if (clear == 1) {
        for (y = 0; y < height; y++) {
            CallsFastClearMemory(map, width * sizeof(u16));
            map += MAP_WIDTH;
        }
    } else {
        full = BG_MAP_CELL(30, 0, 23);
        for (y = 0; y < height / 2; y++) COPY_WINDOW_ROW();
        full += (FULL_HEIGHT - height) / 2 * MAP_WIDTH;
        if (height & 1) COPY_WINDOW_ROW();
        full += (FULL_HEIGHT - height) / 2 * MAP_WIDTH;
        for (y = 0; y < height / 2; y++) COPY_WINDOW_ROW();
    }
}
