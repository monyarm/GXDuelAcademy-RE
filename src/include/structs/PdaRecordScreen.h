#ifndef PDA_RECORD_SCREEN_H
#define PDA_RECORD_SCREEN_H

/* The PDA's screen of the duelists' bios and duel records (F_080C3140 runs it). Fields
   unk_<offset>[_<bit>] until named. */
struct PdaRecordScreen
{
    u32 duelist:4; /* the one under the cursor (table_17F322C) */
    u32 unk_0_4:3;
    u32 unk_0_7:2;
    u32 unk_0_9:2;
    u32 cell:8;                            /* the chosen record, 3 in a row */
    u16 known:8;                           /* a bit per duelist: name and bio are shown */
    u16 unk_3_3:8 __attribute__((packed)); /* a bit per duelist: the record can be opened */
    u8 unk_4_3:5;
    u8 unk_5;
    u16 text_height; /* in tiles */
    u16 unk_8;
    u8 unk_A[2];
};

extern struct PdaRecordScreen PdaRecordScreen;

#endif
