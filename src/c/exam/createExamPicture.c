#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"
extern const u8 *const exam_ui_tiles_table[];
extern const u16 *const exam_ui_palettes_table[];
void CopyData(void *dst, const void *src, u32 size);
u32 F_080A8194(struct ObjWindowPiece **sprites, u32 position, u32 size, u32 tile, u32);

void CreateExamPicture(u32 which) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x2E80, exam_ui_tiles_table[which + 10], 12, 4);
    CopyData(&OBJ_PLTT, exam_ui_palettes_table[which + 10], 32);
    screen->picture_sprite_count =
        F_080A8194(screen->picture_sprites, SCREEN_POSITION(72, 64), 0x4000C, 0x174, 0x200);
    for (i = 0; i < screen->picture_sprite_count; i++) {
        screen->picture_sprites[i]->unk_14 &= 31;
        screen->picture_sprites[i]->unk_14 &= 96;
    }
}
