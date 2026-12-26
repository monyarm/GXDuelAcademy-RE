#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"
extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CopyData(void *dst, const void *src, u32 size);

void CreateExamPicture(u32 which) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    LoadTiles2D(OBJ_TILE_ADDRESS(0x174), exam_ui_tiles_table[which + 10], 12, 4);
    CopyData(OBJ_PALETTE(0), exam_ui_palettes_table[which + 10], 32);
    screen->picture_sprite_count =
        CreateSprites(screen->picture_sprites, SCREEN_POSITION(72, 64), 0x4000C, 0x174, 0x200);
    for (i = 0; i < screen->picture_sprite_count; i++) {
        SET_SPRITE_PRIORITY(screen->picture_sprites[i], 0);
        SET_SPRITE_ORDER(screen->picture_sprites[i], 0);
    }
}
