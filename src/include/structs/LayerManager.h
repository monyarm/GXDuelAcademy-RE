#ifndef LAYER_MANAGER_H
#define LAYER_MANAGER_H

struct Layer
{
    u8 unk_0[0xAA];
    u8 in_use:1;
    u8 unk_AA_1:1; /* set by F_08001958, cleared by F_08001990 */
    u8 unk_AA_2:6;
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

#endif
