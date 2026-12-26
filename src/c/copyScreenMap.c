#include "global.h"
#include "structs/TextState.h"

/* copies a picture's screen map (size: height << 8 | width) into a BG map of 32 columns, leaving out blank
   cells; its tiles start at first_tile and its palettes at bank */
void CopyScreenMap(u16 *map, const u16 *cells, u16 size, u8 bank, u16 first_tile) {
    s32 width = LOW_BYTE(size);
    s32 height = HIGH_BYTE(size);
    s32 y, x;

    for (y = 0; y < height; y++) {
        for (x = 0; x < width; x++) {
            if (*cells & SCREEN_ID_MASK)
                map[x] = ((first_tile + *cells) & 0xFFF) | ((*cells & 0xF000) + (bank << 12));
            cells++;
        }
        map += 32;
    }
}
