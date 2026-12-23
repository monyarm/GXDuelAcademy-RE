#ifndef LAYER_MANAGER_H
#define LAYER_MANAGER_H

#include "structs/ObjAnime.h"

struct Layer
{
    u16 unk_0; /* of a room's two: the character (EventNpcPart) */
    u16 unk_2;
    u16 unk_4;
    u16 unk_6;
    u16 unk_8;
    u16 unk_A;
    u16 unk_C;
    u16 anim;
    u8 unk_10[0x28];
    struct ObjAnime unk_38;
    u8 unk_4C[0x58];
    u16 unk_A4;
    u16 unk_A6;
    u16 unk_A8;
    u8 in_use:1;
    u8 unk_AA_1:1; /* set by F_08001958, cleared by F_08001990 */
    u8 unk_AA_2:1; /* set and cleared by F_080014B0 */
    u8 unk_AA_3:5;
    u8 unk_AB[1];
};

/* what SysState.layers points at (F_08001D90 sets it up) */
struct LayerManager
{
    u8 unk_0[4];
    u16 count; /* 1 or 2 */
    u16 unk_6;
    u16 unk_8;
    u16 unk_A;
    struct Layer layers[2];
    u8 unk_164[0x54];
}; /* size 0x1B8 */

extern struct LayerManager RoomNpcs; /* the two characters of the room screen */

#endif
