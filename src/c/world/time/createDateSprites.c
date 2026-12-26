#include "global.h"
#include "sheets.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/TextState.h"
#include "structs/Sprite.h"

extern const u16 ui_system_debug_font_pal[];
void FormatDate(u32 day, char *out, u32 with_weekday);
void FadeScreenToBlack(void);

/* returns their number */
u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct Sprite **sprites) {
    char text[48];
    s32 width, shown, tiles;
    u32 i, count = 0;

    SET_TEXT_FONT(1, 1, 0);
    FormatDate(day, text, 1);
    width = GetTextWidth(text);
    shown = width + 2;
    tiles = (width + 9) >> 3;
    InitTextCanvas(tiles, 2);
    DrawText(1, 2, 0x2107, text);
    DrawText(1, 2, 0x101, text);
    CopyTextToObj(OBJ_TILE_ADDRESS(tile), 0);
    count = CreateSprites(sprites, SCREEN_POSITION(0, 120), HALVES((u16)tiles, 2), HALVES((u16)tile, palette),
                          count);
    for (i = 0; i < count; i++) {
        SET_SPRITE_PRIORITY(sprites[i], 0);
        SET_SPRITE_ORDER(sprites[i], 0);
        SHOW_SPRITE(sprites[i]);
    }
    sprites[0]->scale_x = shown;
    LOAD_PALETTES(OBJ_PALETTE(palette), ui_system_debug_font_pal, 1);
    *BG_COLOR(0) = 0;
    FadeScreenToBlack();
    return count;
}
