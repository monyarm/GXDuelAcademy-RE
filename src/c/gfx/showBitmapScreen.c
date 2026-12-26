#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

struct Picture
{
    u16 width, height;
    u8 pixels[1];
};

/* a full-screen bitmap: the number of colors, a halfword, the colors and the picture */
void ShowBitmapScreen(const u16 *data) {
    const u16 *colors = data + 2;
    u32 size = data[0] * 2;
    const struct Picture *picture = (const struct Picture *)((const u8 *)colors + size);
    const void *pixels = picture->pixels;

    LoadDataInWordChuncks(&VRAM, pixels, picture->width * picture->height);
    LoadDataInWordChuncks(BG_PALETTE(0), colors, size);
}
