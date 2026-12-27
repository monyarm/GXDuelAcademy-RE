#ifndef PDA_DUELISTS_SCREEN_H
#define PDA_DUELISTS_SCREEN_H

/* The PDA's screen of the duelists' bios and duel records (RunPdaDuelists runs it). */
struct PdaDuelistsScreen
{
    u32 duelist:4;
    u32 unk_0_4:3;
    u32 unk_0_7:2;
    u32 unk_0_9:2;
    u32 cell:8;  /* the chosen record, 3 in a row */
    u16 known:8; /* a bit per duelist: name and bio are shown */
    u16 open_records:8 __attribute__((packed));
    u8 unk_4_3:5;
    u8 unk_5;
    u16 text_height;
    u16 scroll_row; /* first visible text row */
    u8 unk_A[2];
};

extern struct PdaDuelistsScreen PdaDuelistsScreen;

#endif
