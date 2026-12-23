#ifndef GAME_OBJ_FRAME_H
#define GAME_OBJ_FRAME_H

#include "global.h"

/* one OBJ of a frame */
struct ObjPiece
{
    u8 tile;
    u8 x:4;
    u8 y:4;
    u16 unk_2_0:6;
    u16 size:2;
    u16 unk_2_8:6;
    u16 shape:2;
};

struct ObjFrame
{
    u32 count;
    struct ObjPiece pieces[4];
};

#endif
