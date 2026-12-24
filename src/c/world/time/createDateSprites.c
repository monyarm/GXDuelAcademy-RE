#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/TextState.h"
#include "structs/Unk1DC.h"

extern const u16 ui_system_debug_font_pal[];
void FormatDate(u32 day, char *out, u32 with_weekday);
u32 F_080A8194(struct ObjWindowPiece **sprites, u32 position, u32 size, u32 tile, u32);
void FadeScreenToBlack(void);

/* makes sprites with a day's date; returns their number */
u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct ObjWindowPiece **sprites) {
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
    CopyTextToObj((u8 *)&OBJ_VRAM + tile * 32, 0);
    count =
        F_080A8194(sprites, SCREEN_POSITION(0, 120), (u16)tiles | 2 << 16, (u16)tile | palette << 16, count);
    for (i = 0; i < count; i++) {
        sprites[i]->unk_14 &= 31;
        sprites[i]->unk_14 &= 96;
        sprites[i]->flags &= 0xFCFF;
    }
    sprites[0]->scale_x = shown;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + palette * 32, ui_system_debug_font_pal, 32);
    *(u16 *)&PLTT = 0;
    FadeScreenToBlack();
    return count;
}
