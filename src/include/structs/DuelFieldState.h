#ifndef DUEL_FIELD_STATE_H
#define DUEL_FIELD_STATE_H

#include "structs/ObjAnime.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct DuelFieldState
{
    u8 unk_0_0:1;
    u16 unk_0_1:8 __attribute__((packed));
    u16 step:8 __attribute__((packed)); /* of the running effect: a cut-in, a new field mat, ... */
    u32 unk_0_17:8;
    u32 layout:2; /* of the duel field, 0..2 (duel_field_maps) */
    u32 unk_0_27:5;
    u16 flags;
    u16 unk_6;
    u16 mat; /* the field mat shown, or to change to (FIELD_MAT_CASES) */
    u16 unk_A;
    u16 unk_C;
    u16 unk_E;
    u16 unk_10[2]; /* indexed (_F_08099668) */
    u8 unk_14;
    u8 unk_15[1];
    u16 unk_16;
    u8 unk_18_0:1;
    u8 unk_18_1:7;
    u8 unk_19;
    u8 unk_1A_0:4;
    u8 unk_1A_4:4;
    u8 unk_1B;
    u16 unk_1C_0:12;
    u16 unk_1C_12:1;
    u16 unk_1C_13:1;
    u16 unk_1C_14:1;
    u16 unk_1C_15:1;
    u16 unk_1E;
    u8 unk_20;
    u8 unk_21;
    u8 unk_22_0:4;
    u8 unk_22_4:4;
    u8 unk_23[1];
    u32 unk_24;
    u8 unk_28;
    u8 unk_29;
    u8 unk_2A;
    u8 unk_2B[2]; /* by player: the first card shown of a hand of more than 10 cards */
    u8 unk_2D[1];
    u16 unk_2E;
    u8 unk_30;
    u8 unk_31;
    u8 unk_32[2];
    u32 unk_34;
    struct ObjAnime unk_38;
    struct ObjAnime screen_object; /* of the current duel screen state */
    u8 unk_60;
    u8 unk_61;
    u8 unk_62;
    u8 unk_63[1];
    u16 unk_64;
    u8 unk_66[0x2A];
    u32 unk_90_0:22;
    u32 unk_90_22:10;
    u8 unk_94_0:1;
    u8 unk_94_1:7;
    u8 unk_95_0:7;
    u8 unk_95_7:1;
    u8 unk_96;
    u8 unk_97[1];
}; /* size 0x98 */

extern struct DuelFieldState DuelFieldState;

#endif
