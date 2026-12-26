#ifndef GAME_OBJ_FRAME_H
#define GAME_OBJ_FRAME_H

#include "global.h"

/* one OBJ of a frame */
struct ObjPiece
{
    u8 tile;
    u8 x:4;
    u8 y:4;
    u16 shape; /* enum ObjShape */
};

struct ObjFrame
{
    u8 count:4;
    u8 unk_1[3];
    struct ObjPiece pieces[4];
};

#endif
