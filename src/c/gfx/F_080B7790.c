#include "global.h"
#include "game/gfx.h"
#include "game/obj_frame.h"
#include "structs/SysState.h"

extern const struct ObjFrame deck_cursor_frames[];
void F_080B7790(u32 x, u32 y) {
    u16 frame = (SysState.frame_count / 5) % 3;
    const struct ObjFrame *f = &deck_cursor_frames[frame];
    s32 i;

    for (i = 0; i < (s32)((((u32) * (u8 *)f) << 28) >> 28); i++) {
        u32 tile_base = 0x3A0 + frame * 3;
        const struct ObjPiece *p = &f->pieces[i];
        AddOamEntry(POSITION(x + p->x, y + p->y), *(u16 *)((u8 *)p + 2), OBJ_TILE(tile_base + p->tile, 1, 1));
    }
}
