#include "global.h"

extern const void *const blue_box_set[];

/* its colors 2 and 4 become color 5 and 1 of the text */
void LoadTextBoxPalette(u16 *palette, u16 style) {
    const void *const *palettes = &blue_box_set[1];

    LoadDataInWordChuncks(palette, palettes[style], 32);
    palette[2] = GetTextColor(5, 0);
    palette[4] = GetTextColor(1, 0);
}
