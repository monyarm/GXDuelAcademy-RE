#ifndef CARD_LIST_PARAMS_H
#define CARD_LIST_PARAMS_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct CardListParams
{
    u32 unk_0_0:11;
    u32 unk_0_11:10;
    u32 unk_0_21:11;
    u32 unk_4;
    u32 unk_8_0:12;
    u32 unk_8_12:5;
    u32 unk_8_17:15;
    u16 unk_C[16];          /* indexed (_F_080888C0, _F_0808897C) */
    u8 unk_2C_0:1;
    u8 unk_2C_1:7;
    u8 unk_2D[0x3];
}; /* size 0x30 */

extern struct CardListParams CardListParams;

#endif
