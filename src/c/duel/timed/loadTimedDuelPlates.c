#include "global.h"
#include "structs/TextState.h"

extern const u8 *const puzzle_plate_palettes[];
extern const u8 *const puzzle_plate_tiles[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void FastClearMemory(void *dst, s32 size);
void F_080C978C(u16, u16);

/* loads the plate of a puzzle: six blocks of 2 x 7 tiles, each row with an empty tile after it */
void LoadTimedDuelPlates(u16 plate) {
    u8 *dst;
    const u8 *src;
    s32 i;

    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x100, puzzle_plate_palettes[plate], 32);
    dst = (u8 *)&OBJ_VRAM + 0x20;
    src = puzzle_plate_tiles[plate];
    for (i = 0; i < 6; i++) {
        LoadDataInWordChuncks(dst, src, 7 * 32);
        dst += 7 * 32;
        src += 7 * 32;
        FastClearMemory(dst, 32);
        dst += 32;
        LoadDataInWordChuncks(dst, src, 7 * 32);
        dst += 7 * 32;
        src += 7 * 32;
        FastClearMemory(dst, 32);
        dst += 17 * 32;
        if (i % 3 == 2) {
            FastClearMemory(dst, 16 * 32);
            dst += 32 * 32;
        }
    }
    for (i = 0; i < 20; i++) F_080C978C(plate * 20 + i, i);
}
