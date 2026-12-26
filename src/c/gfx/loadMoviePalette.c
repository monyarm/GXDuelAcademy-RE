#include "global.h"

/* a movie's palette: the number of colors and then the colors, at file[2] */
void LoadMoviePalette(const s32 *file, u8 palette) {
    const u16 *colors = (const u16 *)((const u8 *)file + file[2]);

    LoadDataInWordChuncks(OBJ_PALETTE(palette), colors + 2, *colors * 2);
}
