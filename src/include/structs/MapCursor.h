#ifndef MAP_CURSOR_H
#define MAP_CURSOR_H

#include "structs/Unk1DC.h"

/* the island map's cursor */
struct MapCursor
{
    struct ObjWindowPiece *sprite;
    s32 x; /* in 1/16 pixels */
    s32 y;
    struct ObjWindowPiece *others[4];
    u8 unk_1C[2];
    u16 ways;          /* a bit per next_areas that is not -1 */
    s16 next_areas[4]; /* the nearest one above, below, left and right; -1 for none */
    s16 area;
    u8 unk_2A[4];
    u16 unk_2E;
    u16 unk_30;
    u8 unk_32[2];
};

extern struct MapCursor MapCursor;

#endif
