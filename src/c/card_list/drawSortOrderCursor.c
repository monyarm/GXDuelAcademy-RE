#include "global.h"
#include "game/gfx.h"
#include "game/obj_frame.h"
#include "structs/SysState.h"

extern const struct ObjFrame sort_order_cursor_frames[];

void DrawSortOrderCursor(u32 x, u32 y) {
    u32 frame = SysState.frame_count / 5 % 3;
    const struct ObjFrame *shown = &sort_order_cursor_frames[frame];
    s32 i;

    for (i = 0; i < shown->count; i++) {
        u32 tile = 0x3A0 + frame * 3;
        const struct ObjPiece *piece = &shown->pieces[i];

        AddOamEntry(POSITION(x + piece->x, y + piece->y), piece->shape, OBJ_TILE(tile + piece->tile, 1, 1));
    }
}
