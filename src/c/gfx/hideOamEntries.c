#include "global.h"
#include "structs/SysState.h"

/* struct OamEntry with the fields this function sets */
struct OamBits
{
    u8 y;
    u8 mode:2;
    u8 unk_1_2:6;
    u16 x;
    u8 tile;
    u8 tile_high:2;
    u8 priority:2;
    u8 palette:4;
    u16 affine;
};
struct OamBitsBuffer
{
    struct OamBits entries[128];
};
#define OAM ((struct OamBitsBuffer *)SysState.obj_affine)

/* clears the entries from `from` to before `to`: not shown, behind everything */
void HideOamEntries(s32 from, s32 to) {
    s32 i;

    for (i = from; i < to; i++) {
        u32 *entry = (u32 *)&OAM->entries[i];

        *entry++ = 0;
        *entry = 0;
        OAM->entries[i].priority = 3;
        OAM->entries[i].mode = 2;
    }
}
