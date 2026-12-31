#ifndef GAME_OAM_OBJECT_H
#define GAME_OAM_OBJECT_H

#include "structs/SysState.h"

/* struct OamEntry by the hardware's fields */
struct OamObject
{
    u16 y:8;
    u16 mode:2;
    u16 blend:2;
    u16 mosaic:1;
    u16 is_8bpp:1;
    u16 shape:2;
    u16 x:9;
    u16 unused:3;
    u16 flip_x:1;
    u16 flip_y:1;
    u16 size:2;
    u16 tile:10;
    u16 priority:2;
    u16 palette:4;
    s16 affine;
};
struct OamObjects
{
    struct OamObject entries[OAM_ENTRIES];
};

#define OAM_OBJECT(i) (((struct OamObjects *)SysState.obj_affine)->entries[i])

#endif
