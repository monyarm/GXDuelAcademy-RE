#include "global.h"
#include "structs/TextState.h"
extern const u8 *const puzzle_plate_palettes[];
extern const u8 *const puzzle_plate_tiles[];
void F_080EA8BC(u16 index);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void FastClearMemory(void *dst, u32 size);

/* loads the 6 plates of the puzzle list in the color of the level: 7 and 8 have their own, so do those above */
void LoadPuzzlePlates(u16 level, u16 count) {
    u32 set = 0;
    const u8 *src;
    u8 *dst;
    s32 i;

    if (level > 8) set = 4;
    else if (level > 6) set = 1;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x100, puzzle_plate_palettes[set], 32);
    dst = (u8 *)&OBJ_VRAM + 32;
    src = puzzle_plate_tiles[set];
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
            FastClearMemory(dst, 0x200);
            dst += 0x400;
        }
    }
    for (i = 0; i < count; i++) F_080EA8BC(i);
}
