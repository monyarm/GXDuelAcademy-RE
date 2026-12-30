#ifndef PDA_DUELISTS_SCREEN_H
#define PDA_DUELISTS_SCREEN_H

/* The PDA's screen of the duelists' bios and duel records (RunPdaDuelists runs it). */
struct PdaDuelistsScreen
{
    u32 duelist:4;
    u32 column:3;     /* cursor column of the 3x3 grid: 0 left, 1 middle, 2 right */
    u32 center_row:2; /* cursor row in the middle column */
    u32 side_row:2;   /* cursor row in the left and right columns: 0 top, 2 bottom */
    u32 cell:8;       /* the chosen record, 3 in a row */
    u16 known:8;      /* a bit per duelist: name and bio are shown */
    u16 open_records:8 __attribute__((packed));
    u8 unused_4_3:5;
    u8 unused_5;
    u16 text_height;
    u16 scroll_row; /* first visible text row */
    u8 unused_A[2];
};

extern struct PdaDuelistsScreen PdaDuelistsScreen;

/* the duelists on it, and who they are */
#define PDA_DUELIST_COUNT 7
extern const u32 pda_duelist_characters[];

/* how LoadDuelistIcon loads an icon; each look has two pictures, the second for the chosen one */
enum DuelistIconLook
{
    ICON_IN_COLOR = 0,
    ICON_IN_COLOR_CHOSEN = 1,
    ICON_GRAY = 2,
    ICON_GRAY_CHOSEN = 3,
};
typedef enum DuelistIconLook DuelistIconLook16 __attribute__((mode(HI)));

#endif
