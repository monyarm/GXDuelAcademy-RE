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
    u16 unk_14; /* 2 while the text starts with a # */
    u8 unk_16[0x2A];
    const void *text; /* ShopDialogueShow */
    u8 unk_44[0x110];
    s32 (*unk_154[10])(u16);
    u16 unk_17C[10];
    u16 unk_190; /* the entry of unk_154 to run, from 1; 0 for none */
    u16 unk_192; /* its argument */
    u8 unk_194[4];
    u8 unk_198_0:4;
    u8 unk_198_4:1;
    u8 unk_198_5:3;
    u8 unk_199[3];
};

#endif
