#ifndef CARD_LIST_SCREEN_H
#define CARD_LIST_SCREEN_H

#include "structs/CardListData.h"

/* the part of a list that is on the screen */
struct CardListScroll
{
    u8 unk_0_0:1;
    u8 unk_0_1:4;
    u8 unk_0_5:1;
    u16 top:12 __attribute__((packed));
    u16 cursor:8; /* below it */
    u32 unk_0_26:6;
};

struct RelatedCards;

/* how the lists are shown */
enum CardListView
{
    LIST_VIEW_PICTURES = 0,       /* 14 in a row */
    LIST_VIEW_HALVES = 1,         /* both lists side by side */
    LIST_VIEW_SMALL_PICTURES = 3, /* 9 in a row */
};

struct CardListScreen
{
    u16 bg_maps[3][32][32];        /* three 32x32 BG screen maps (u16 cells); the code writes single cells */
    void (*vblank_callback)(void); /* SysState's, which the screen replaced */
    struct CardListScroll scroll[2];
    u8 unk_180C_0:1;
    u8 view:4; /* enum CardListView */
    u16 unk_180C_5:4;
    u8 unk_180C_9:1;
    u8 unk_180C_10:1;
    u32 unk_180C_11:7;
    u16 unk_180C_18:7 __attribute__((packed));
    u32 unk_180C_25:7;
    void (*draw_entry)(s32 x, s32 y, struct CardListEntry *entry);
    void (*unk_1814)(u32);
    u8 unk_1818_0:1;
    u8 unk_1818_1:5;
    u8 unk_1818_6:2;
    u8 unk_1819[3];
    u32 menu_entries; /* a bit per entry the menu shows, by its number */
    u16 menu_entry:5;
    u16 unk_1820_5:5;
    u8 unk_1820_10:4;
    u16 unk_1820_14:1;
    u8 unk_1820_15:1;
    u8 related_shown:1; /* the menu has "Related Cards" */
    u8 unk_1822_1:1;
    u8 deck:4; /* the deck being edited */
    u8 unk_1822_6:1;
    u16 unk_1822_7:4;
    u16 unk_1822_11:5;
    u8 unk_1824[0x94];
    u32 unk_18B8;
    u8 unk_18BC[0x1C];
    u16 unk_18D8_0:1;
    u16 unk_18D8_1:6;
    u16 unk_18D8_7:9;
    u8 unk_18DA;
    u16 card:12 __attribute__((packed)); /* the one whose picture is shown */
    u16 unk_18DC_4:8;
    s8 unk_18DC_12:1;
    u8 unk_18DC_13:3;
    u16 card_motion; /* how the picture moves, in the low 4 bits: SetCardMotion */
    u16 unk_18E0_0:15;
    u16 unk_18E0_15:1;
    u16 unk_18E2_0:15;
    u16 unk_18E2_15:1;
    u8 unk_18E4_0:1;
    u8 unk_18E4_1:1;
    u8 unk_18E4_2:6;
    u8 unk_18E5[1];
    u16 unk_18E6;
    u16 unk_18E8;
    u8 unk_18EA_0:4;
    u8 unk_18EA_4:4;
    u8 unk_18EB[1];
    u16 unk_18EC;
    u16 text_box_shown:1;
    u16 option_picker_shown:1;
    u16 unk_18EE_2:1;
    u16 unk_18EE_3:1;
    /* whose related cards are listed: bits 0..11 the card, 12 which copy, 13 the player */
    u32 related_card:14 __attribute__((packed));
    u8 unk_18F0_2:6;
    u8 unk_18F1[3];
    struct RelatedCards *related;
    u8 related_index:4;
    u8 related_count:4;    /* those of them with cards in the list */
    u8 related_indices[5]; /* and which they are */
    u8 unk_18FE[3];
    u8 unk_1901;
    u8 unk_1902;
    u8 unk_1903_0:2;
    u8 unk_1903_2:6;
    u8 unk_1904[4];
};
ASSERT_SIZE(CardListScreen, 0x1908);

extern struct CardListScreen CardListScreen;

#endif
