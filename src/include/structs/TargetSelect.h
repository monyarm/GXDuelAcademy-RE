#ifndef TARGET_SELECT_H
#define TARGET_SELECT_H

/* TargetSelect.phase */
enum Phase
{
    PHASE_DRAW = 0,
    PHASE_STANDBY = 1, /* Thunder of Ruler */
    PHASE_MAIN_1 = 2,
    PHASE_BATTLE = 3,
    PHASE_MAIN_2 = 4, /* Embodiment of Apophis takes 2 and 4 */
    PHASE_END = 5,
};

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct TargetSelect
{
    u8 field[2][11]; /* per player: 5 monster, 5 spell/trap, 1 field zone; card-location bytes */
    u8 unk_16[2];
    u8 unk_18_0:1;
    u8 unk_18_1:7;
    u8 unk_19[3];
    u16 unk_1C_0:16;
    u8 unk_1E_0:1;
    u8 turn_player:1;
    u8 phase:3; /* enum Phase */
    u8 unk_1E_5:3;
    u8 unk_1F_0:5;
    u8 unk_1F_5:3;
    u32 unk_20_0:15;
    u32 unk_20_15:8;
    u32 unk_20_23:9;
    u32 unk_24_0:15;
    u32 unk_24_15:8;
    u32 unk_24_23:9;
    u32 unk_28_0:15;
    u32 unk_28_15:8;
    u32 unk_28_23:9;
    u8 unk_2C;
    u8 unk_2D[3];
    u32 unk_30_0:12;
    u32 unk_30_12:6;
    u32 unk_30_18:14;
    u16 unk_34_0:8;
    u16 unk_34_8:8;
    u16 unk_36;
    u8 unk_38[0xC];
    u8 unk_44;
    u8 unk_45[1];
    u16 unk_46; /* tested as a whole word by EffectSasukeSamurai4 */
    u16 unk_48;
    u8 unk_4A[0xC];
    u16 unk_56_0:8;
    u16 unk_56_8:8;
    u32 unk_58_0:9;
    u32 unk_58_9:8;
    u32 unk_58_17:15;
    u16 unk_5C_0:6;
    u16 unk_5C_6:2;
    u16 unk_5C_8:8;
    u8 unk_5E[2];
}; /* size 0x60 */

extern struct TargetSelect TargetSelect;

#endif
