#ifndef CARD_LIST_SCREEN_H
#define CARD_LIST_SCREEN_H

#include "structs/CardListData.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct CardListScreen
{
    u16 bg_maps[3][32][32];        /* three 32x32 BG screen maps (u16 cells); the code writes single cells */
    void (*vblank_callback)(void); /* SysState's, which the screen replaced */
    u8 unk_1804_0:1;
    u8 unk_1804_1:4;
    u8 unk_1804_5:1;
    u32 unk_1804_6:12;
    u32 unk_1804_18:14;
    u8 unk_1808_0:1;
    u8 unk_1808_1:4;
    u32 unk_1808_5:1;
    u32 unk_1808_6:12;
    u32 unk_1808_18:14;
    u8 unk_180C_0:1;
    u32 unk_180C_1:4;
    u16 unk_180C_5:4;
    u8 unk_180C_9:1;
    u8 unk_180C_10:1;
    u32 unk_180C_11:7;
    u16 unk_180C_18:7 __attribute__((packed));
    u32 unk_180C_25:7;
    void (*draw_entry)(s32 x, s32 y, struct CardListEntry *entry); /* one row of the list */
    void (*unk_1814)(u32);
    u8 unk_1818_0:1;
    u8 unk_1818_1:5;
    u8 unk_1818_6:2;
    u8 unk_1819[3];
    u32 menu_entries; /* a bit per entry the menu shows, by its number */
    u16 menu_entry:5; /* the chosen one */
    u16 unk_1820_5:5;
    u8 unk_1820_10:4;
    u16 unk_1820_14:1;
    u8 unk_1820_15:1;
    u16 unk_1822_0:7;
    u16 unk_1822_7:4;
    u16 unk_1822_11:5;
    u8 unk_1824[0x94];
    u32 unk_18B8;
    u8 unk_18BC[0x1C];
    u16 unk_18D8_0:1;
    u16 unk_18D8_1:6;
    u16 unk_18D8_7:9;
    u8 unk_18DA;
    u8 unk_18DB;
    u16 unk_18DC_0:4;
    u16 unk_18DC_4:8;
    u16 unk_18DC_12:4;
    u16 unk_18DE_0:4;
    u16 unk_18DE_4:12;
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
    u16 unk_18EE_1:3;
    u16 unk_18EE_4:12;
    u8 unk_18F0_0:2;
    u8 unk_18F0_2:6;
    u8 unk_18F1[3];
    u32 unk_18F4;
    u8 unk_18F8_0:4;
    u8 unk_18F8_4:4;
    u8 unk_18F9;
    u8 unk_18FA[7];
    u8 unk_1901;
    u8 unk_1902;
    u8 unk_1903_0:2;
    u8 unk_1903_2:6;
    u8 unk_1904[4];
}; /* size 0x1908 */

extern struct CardListScreen CardListScreen;

/* the part of each of the two lists that is on the screen: CardListScreen from unk_1804_0 on, by index */
struct CardListView
{
    u32 unk_0_0:6;
    u32 top:12;   /* the first entry shown */
    u32 cursor:8; /* below it */
    u32 unk_0_26:6;
};
struct CardListViews
{
    u8 unk_0[0x1804];
    struct CardListView views[2];
};
#define CARD_LIST_VIEWS (((struct CardListViews *)&CardListScreen)->views)

#endif
