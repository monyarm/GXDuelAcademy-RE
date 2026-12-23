#ifndef UNK_1C8_H
#define UNK_1C8_H

/* what SysState.unk_1C8 points at */
struct Unk1C8
{
    u8 unk_0[8];
    u8 bg; /* the number of its background layer */
    u8 unk_9[7];
    u16 unk_10;
    u16 unk_12;
    u8 unk_14[0x2C];
    const void *text; /* ShopDialogueShow */
    u8 unk_44[0x110];
    u32 unk_154[10];
    u16 unk_17C[10];
    u8 unk_190[8];
    u8 unk_198_0:4;
    u8 unk_198_4:1;
    u8 unk_198_5:3;
    u8 unk_199[3];
};

#endif
