#ifndef PROMPT_STATE_H
#define PROMPT_STATE_H

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct PromptState
{
    u8 unk_0_0:1;
    u8 unk_0_1:7;
    u8 unk_1;
    u8 unk_2[0x4A];
    u32 unk_4C_0:12;
    u32 unk_4C_12:8;
    u32 unk_4C_20:12;
    u8 unk_50[0xD4];
    u32 unk_124_0:12;
    u32 unk_124_12:8;
    u32 unk_124_20:12;
    u8 unk_128[0x4C];
    u32 unk_174_0:12;
    u32 unk_174_12:8;
    u32 unk_174_20:12;
    u8 unk_178[0x44];
    u8 unk_1BC_0:3;
    u8 unk_1BC_3:1;
    u8 unk_1BC_4:4;
    u8 unk_1BD[0x44];
    u8 unk_201;
    u8 unk_202[0x1FF];
    u8 unk_401;
    u8 unk_402[0x1FF];
    u8 unk_601;
    u8 unk_602[0x1FF];
    u8 unk_801;
    u8 unk_802;
    u8 unk_803[0x2];
    u8 unk_805;
    u8 unk_806[0x2];
    u16 unk_808;
    u16 unk_80A;
    u16 unk_80C;
    u8 unk_80E[0x2];
    u16 unk_810_0:16;
    u8 unk_812;
    u8 unk_813[0x1];
    u16 unk_814_0:16;
    u16 unk_816_0:1;
    u16 unk_816_1:15;
    u8 unk_818;
    u8 unk_819[0x3];
}; /* size 0x81C */

extern struct PromptState PromptState;

#endif
