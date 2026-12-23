#ifndef UNK_1C8_H
#define UNK_1C8_H

/* what SysState.unk_1C8 points at */
struct Unk1C8
{
    u32 unk_0;
    s32 result; /* DialogUpdateAndCheckBusy returns it at the end */
    u8 bg;      /* the number of its background layer */
    u8 unk_9[5];
    u16 text_id; /* DialogFormatSetup */
    u16 unk_10;
    u16 unk_12;
    s16 step; /* in dialogue_steps; 2 while the text starts with a # */
    u16 substep;
    u16 unk_18;
    u8 unk_1A[2];
    u32 variables[8]; /* shown in the text */
    u16 variable_count;
    u8 unk_3E[2];
    const void *text; /* ShopDialogueShow */
    u8 unk_44[0x100];
    u16 unk_144[5];
    u8 unk_14E[2];
    u32 unk_150;
    s32 (*unk_154[10])(u16);
    u16 unk_17C[10];
    u16 unk_190; /* the entry of unk_154 to run, from 1; 0 for none */
    u16 unk_192; /* its argument */
    u8 unk_194[4];
    u8 unk_198_0:1;
    u8 unk_198_1:1;
    u8 unk_198_2:1;
    u8 unk_198_3:1;
    u8 unk_198_4:1;
    u8 unk_198_5:1;
    u8 unk_198_6:2;
    u8 unk_199[3];
};

#endif
