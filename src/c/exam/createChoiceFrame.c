#include "global.h"
#include "structs/Sprite.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CopyData(void *dst, const void *src, u32 size);
s32 GetExamChoiceX(u32 choice);

/* makes the four sprites of the frame around the chosen picture */
void CreateChoiceFrame(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x2A80, exam_ui_tiles_table[3], 4, 1);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x2B00, exam_ui_tiles_table[4], 4, 1);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x3C0, exam_ui_tiles_table[5], 1, 4);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x3E0, exam_ui_tiles_table[6], 1, 4);
    CopyData((u8 *)&OBJ_PLTT + 0x20, exam_ui_palettes_table[3], 32);
    screen->frame_x = GetExamChoiceX(screen->choice);
    screen->frame_y = 90;
    screen->arrows[0] = AllocateSprite(screen->frame_x, 90, 30);
    screen->arrows[1] = AllocateSprite(screen->frame_x + 8, screen->frame_y, 340);
    screen->arrows[2] = AllocateSprite(screen->frame_x + 32, screen->frame_y + 8, 31);
    screen->arrows[3] = AllocateSprite(screen->frame_x, screen->frame_y + 32, 344);
    screen->arrows[0]->shape = SPRITE_SHAPE(8, 32);
    screen->arrows[1]->shape = SPRITE_SHAPE(32, 8);
    screen->arrows[2]->shape = SPRITE_SHAPE(8, 32);
    screen->arrows[3]->shape = SPRITE_SHAPE(32, 8);
    for (i = 0; i < 4; i++) {
        screen->arrows[i]->palette = 1;
        SET_SPRITE_ORDER(screen->arrows[i], 1);
        SET_SPRITE_PRIORITY(screen->arrows[i], 0);
    }
}
