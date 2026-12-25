#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
u32 PaletteTransformPixel(u32 pixels, u32 palette);

/* the art of a Token: 80x80 pixels, 8bpp */
struct TokenArt
{
    u16 palette[64];
    u16 pixels[80 * 80 / 2];
};
extern const struct TokenArt *const token_pointer_table[];

/* loads a Token's art into the 2D OBJ tiles, with its colors at a palette bank */
void RenderCardSpriteToVram(u16 token, u16 tile, u8 palette) {
    const u16 *src = token_pointer_table[token]->pixels;
    s32 row, i;

    for (row = 0; row < 10; row++) {
        u16 *dst = (u16 *)OBJ_TILE_ADDRESS(row * 32 + tile);

        for (i = 0; i < 80 * 8 / 2; i++) *dst++ = PaletteTransformPixel(*src++, palette);
    }
    LoadDataInWordChuncks(OBJ_PALETTE(palette), token_pointer_table[token], 128);
}
