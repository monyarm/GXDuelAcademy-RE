#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);

/* shows a number of 1 to 99 in the middle of the exam's screen, behind its picture (13) */
s32 ShowExamNumber(u32 number) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 least = 1, i;

    if (number < least) number = least;
    if (number > 99) number = 99;
    LoadTiles2D(OBJ_TILE_ADDRESS(0x174), exam_ui_tiles_table[13], 4, 4);
    if (number < 10) {
        u8 *tiles = OBJ_TILE_ADDRESS(0x178);

        for (i = 0; i < 4; i++) {
            CallsFastClearMemory(tiles, 32);
            tiles += 32 * 32;
        }
        tiles = OBJ_TILE_ADDRESS(0x17B);
        for (i = 0; i < 4; i++) {
            CallsFastClearMemory(tiles, 32);
            tiles += 32 * 32;
        }
        LoadTiles2D(OBJ_TILE_ADDRESS(0x179), exam_ui_tiles_table[number + 14], 2, 4);
    } else {
        u8 *tiles = OBJ_TILE_ADDRESS(0x178);

        LoadTiles2D(tiles, exam_ui_tiles_table[Div(number, 10) + 14], 2, 4);
        tiles += 2 * 32;
        LoadTiles2D(tiles, exam_ui_tiles_table[Mod(number, 10) + 14], 2, 4);
    }
    CopyData(OBJ_PALETTE(0), exam_ui_palettes_table[13], 32);
    screen->picture_sprite_count =
        CreateSprites(screen->picture_sprites, SCREEN_POSITION(64, 24), 0x40008, 0x174, 0x200);
    for (i = 0; i < screen->picture_sprite_count; i++) {
        SET_SPRITE_PRIORITY(screen->picture_sprites[i], 0);
        SET_SPRITE_ORDER(screen->picture_sprites[i], 0);
    }
}
