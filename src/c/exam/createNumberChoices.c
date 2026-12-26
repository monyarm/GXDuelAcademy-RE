#include "global.h"
#include "structs/Sprite.h"
#include "game/text.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

void CreateNumberChoices(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i, j;

    TextState.large = 0;
    TextState.wrap = 1;
    SELECT_FONT_GLYPHS();
    for (i = 0; i < screen->choice_count; i++) {
        u32 tile = exam_choice_tiles.color[i];
        void *tiles = OBJ_TILE_ADDRESS(tile);
        u32 size, count, x, y;
        u16 width, height;

        InitTextCanvasClip(5, 5, 1, 2);
        size = MeasureText(1, 1, TEXT_OUTLINE | 0xF7, screen->choice_texts[i]);
        InitTextCanvasClip(5, 5, 1, 2);
        width = size;
        height = HIGH_HALF(size);
        x = (40 - width) / 2u;
        y = (40 - height) / 2u;
        DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, screen->choice_texts[i]);
        DrawText(x, y, TEXT_BLUE, screen->choice_texts[i]);
        CopyTextToObj(tiles, 0);
        count = CreateSprites(screen->choice_sprites[i], 0x5A0064, 0x50005, tile, 0x200);
        for (j = 0; j < count; j++) {
            SET_SPRITE_ORDER(screen->choice_sprites[i][j], 2);
            SET_SPRITE_PRIORITY(screen->choice_sprites[i][j], 0);
            screen->choice_sprites[i][j]->palette = 15;
        }
    }
}
