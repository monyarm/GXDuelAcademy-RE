#include "global.h"
#include "structs/MapMenu.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/ExamScreen.h"
#include "game/gfx.h"
#include "game/text.h"

void CopyData(void *dst, const void *src, u32 size);
extern const void *const exam_ui_tiles_table[];
extern const void *const exam_ui_palettes_table[];

/* loads the answers to choose from and the arrows beside them */
void LoadExamChoices(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u8 *map = BG_MAP_CELL(8, 0, 1);
    u32 i;

    REG_DISPCNT &= ~DISPCNT_BG2;
    TextState.large = 0;
    TextState.wrap = 1;
    TextState.glyphs = font_desc_glyphs[TextState.ascii][0];
    for (i = 0; i < screen->choice_count; i++) {
        InitTextCanvasClip(26, 4, 1, 0);
        DrawText(1, 1, 0x2008, screen->choice_texts[i]);
        DrawText(1, 1, 7, screen->choice_texts[i]);
        CopyTextToBg(map, 0);
        map += 26 * 4 * 32;
    }
    LoadTiles2D(OBJ_TILE_ADDRESS(0), exam_ui_tiles_table[26], 1, 2);
    CopyData(BG_PALETTE(48), exam_ui_palettes_table[26], 32);
    for (i = 0; i <= 1; i++) {
        screen->arrows[i] = AllocateSprite(i * 224 + 8, 112, 0);
        SET_SPRITE_PRIORITY(screen->arrows[i], 0);
        SET_SPRITE_ORDER(screen->arrows[i], 2);
        HIDE_SPRITE(screen->arrows[i]);
        screen->arrows[i]->shape = SPRITE_SHAPE(8, 16);
        screen->arrows[i]->palette = 0;
        screen->arrows[i]->origin_x = 4;
        screen->arrows[i]->origin_y = 8;
    }
    screen->arrows[1]->flags |= SPRITE_FLIP_X;
}
