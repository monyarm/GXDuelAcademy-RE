#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u16 card_bitmaps[][3200];
extern const u16 card_palettes[][64];
u32 PaletteTransformPixel(u32 pixels, u32 palette);

/* loads a card's picture as OBJ tiles, its colors from the palette on */
void BlitCardSpriteDirect(u16 card, u16 tile, u8 palette) {
    const u16 *src = card_bitmaps[card];
    s32 row, i;

    for (row = 0; row < 10; row++) {
        u16 *dst = (u16 *)((u8 *)&OBJ_VRAM + (row * 32 + tile) * 32);

        for (i = 0; i < 0x140; i++) *dst++ = PaletteTransformPixel(*src++, palette);
    }
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + palette * 32, card_palettes[card], 128);
}
