#ifndef EFFECT_CONTEXT_H
#define EFFECT_CONTEXT_H

/* fields unk_<offset>[_<bit>] until named; those past 0x4 were read through this base by
   _F_08023D6C (r6 = EffectContext); the block's size is not known */
struct EffectContext
{
    u8 unk_0;
    u8 unk_1[0x4AC];
    u8 unk_4AD_0:5;
    u8 unk_4AD_5:1;
    u8 unk_4AD_6:2;
    u8 unk_4AE[0x96];
    u8 unk_544_0:1;
    u8 unk_544_1:7;
    u8 unk_545;
    u8 unk_546[0x242];
    u8 unk_788;
    u8 unk_789[0x33];
    u32 unk_7BC_0:10;
    u32 unk_7BC_10:8;
    u32 unk_7BC_18:14;
    u8 unk_7C0[0x6];
    u8 unk_7C6;             /* current effect id */
    u8 unk_7C7[0xD];
    u32 unk_7D4;
    u8 unk_7D8_0:7;
    u8 unk_7D8_7:1;
    u8 unk_7D9[0x3];
}; /* size 0x7DC */

extern struct EffectContext EffectContext;

#endif
