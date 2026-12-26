#include "global.h"

void LoadPaletteAt(u16 color, const void *palette) {
    CopyData(BG_PALETTE(color / 16), palette, 32);
}
