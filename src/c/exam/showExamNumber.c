#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CallsFastClearMemory(void *dst, u32 size);
void CopyData(void *dst, const void *src, u32 size);
u32 F_080A8194(struct ObjWindowPiece **sprites, u32 position, u32 size, u32 tile, u32);

/* shows a number of 1 to 99 in the middle of the exam's screen, behind its picture (13) */
s32 ShowExamNumber(u32 number) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 least = 1, i;

    if (number < least) number = least;
    if (number > 99) number = 99;
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x2E80, exam_ui_tiles_table[13], 4, 4);
    if (number < 10) {
        u8 *tiles = (u8 *)&OBJ_VRAM + 0x2F00;

        for (i = 0; i < 4; i++) {
            CallsFastClearMemory(tiles, 32);
            tiles += 32 * 32;
        }
        tiles = (u8 *)&OBJ_VRAM + 0x2F60;
        for (i = 0; i < 4; i++) {
            CallsFastClearMemory(tiles, 32);
            tiles += 32 * 32;
        }
        LoadTiles2D((u8 *)&OBJ_VRAM + 0x2F20, exam_ui_tiles_table[number + 14], 2, 4);
    } else {
        u8 *tiles = (u8 *)&OBJ_VRAM + 0x2F00;

        LoadTiles2D(tiles, exam_ui_tiles_table[Div(number, 10) + 14], 2, 4);
        tiles += 2 * 32;
        LoadTiles2D(tiles, exam_ui_tiles_table[Mod(number, 10) + 14], 2, 4);
    }
    CopyData(&OBJ_PLTT, exam_ui_palettes_table[13], 32);
    screen->picture_sprite_count =
        F_080A8194(screen->picture_sprites, SCREEN_POSITION(64, 24), 0x40008, 0x174, 0x200);
    for (i = 0; i < screen->picture_sprite_count; i++) {
        screen->picture_sprites[i]->unk_14 &= 31;
        screen->picture_sprites[i]->unk_14 &= 96;
    }
}
