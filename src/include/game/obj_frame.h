#ifndef GAME_OBJ_FRAME_H
#define GAME_OBJ_FRAME_H

#include "global.h"

/* one OBJ of a frame */
struct ObjPiece
{
    u8 tile;
    u8 x:4;
    u8 y:4;
    enum ObjShape shape;
};

struct ObjFrame
{
    u8 count:4;
    u8 unused_1[3]; /* zero: a frame in the field tables is a word */
    struct ObjPiece pieces[4];
};

/* the cursor of a list box: corners that move in and out, a frame every 5 frames of the game */
#define DEFINE_DRAW_LIST_CURSOR(name, frames)                               \
    extern const struct ObjFrame frames[];                                  \
                                                                            \
    void name(s32 x, s32 y) {                                               \
        u32 frame = SysState.frame_count / 5 % 3;                           \
        const struct ObjFrame *shown = &frames[frame];                      \
        s32 i;                                                              \
                                                                            \
        for (i = 0; i < shown->count; i++) {                                \
            s32 tile = LIST_TILE_BOX_CURSOR + frame * 3;                    \
            const struct ObjPiece *piece = &shown->pieces[i];               \
                                                                            \
            AddOamEntry(POSITION(x + piece->x, y + piece->y), piece->shape, \
                        OBJ_TILE(tile + piece->tile, 1, 1));                \
        }                                                                   \
    }

#endif
