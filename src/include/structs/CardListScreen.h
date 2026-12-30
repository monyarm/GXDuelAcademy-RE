#ifndef CARD_LIST_SCREEN_H
#define CARD_LIST_SCREEN_H

#include "structs/SaveData.h"

#include "structs/CardListData.h"

/* the part of a list that is on the screen */
struct CardListScroll
{
    u8 drawing_names:1; /* a card a frame */
    u8 names_drawn:4;
    u8 as_pictures:1; /* else a card in a row, with its name */
    u16 top:12 __attribute__((packed));
    u16 cursor:8; /* below it */
    u32 unused_0_26:6;
};

struct RelatedCards;

/* how the lists are shown */
enum CardListView
{
    LIST_VIEW_FIRST = 0, /* only one of the lists, 14 cards in a row */
    LIST_VIEW_BOTH = 1,  /* side by side, 7 in a row */
    LIST_VIEW_SECOND = 2,
    LIST_VIEW_SMALL_PICTURES = 3, /* 9 in a row */
} __attribute__((packed));

/* what the keys move */
enum CardListMode
{
    LIST_MODE_CARDS = 0,
    LIST_MODE_GROUPS = 1,
    LIST_MODE_MENU = 2,
    LIST_MODE_CARD_DETAILS = 3,
    LIST_MODE_SORT_BOX = 4,
    LIST_MODE_DECK_PARTS = 5,
    LIST_MODE_DESCRIPTION = 7,
    LIST_MODE_SCROLL_BAR = 8,
    LIST_MODE_EMPTY = 9,
    LIST_MODE_CARD_SETTINGS = 10,
    LIST_MODE_DECKS = 11,
    LIST_MODE_DECK_EDITOR = 12, /* opened from the trunk */
    LIST_MODE_ERASE_DECK = 13,
    LIST_MODE_COPY_DECK = 14,
    LIST_MODE_NAME_DECK = 15,
    LIST_MODE_RELATED_CARDS = 16,
};
typedef enum CardListMode CardListMode16 __attribute__((mode(HI)));
typedef enum CardListMode CardListMode8 __attribute__((mode(QI)));

enum DeckPart
{
    DECK_PART_ALL = 0,
    DECK_PART_MAIN = 1,
    DECK_PART_SIDE = 2,
    DECK_PART_FUSION = 3,
};
typedef enum DeckPart DeckPart16 __attribute__((mode(HI)));

/* what the picture of the chosen card does: SetCardMotion starts it, AnimateChosenCard runs it */
enum CardMotion
{
    CARD_MOTION_HIDDEN = 0,
    CARD_MOTION_SHOWN = 1,
    CARD_MOTION_COVER = 2,   /* the new picture slides over the old one */
    CARD_MOTION_UNCOVER = 3, /* the old one slides off the new one */
    CARD_MOTION_LEAVE = 4,
    CARD_MOTION_ENTER = 5,
};
typedef enum CardMotion CardMotion16 __attribute__((mode(HI)));
#define CARD_MOTION_MASK  15
#define CARD_FLYING       0x10 /* a card moves over to the other list (StartCardFlight) */
#define CARD_FLYING_MASK  0xF0
#define CARD_FLIGHT_BACK  0x8000 /* to the left, or up */
#define CARD_FLIGHT_SPEED 0x7FFF

/* the entries of a card list's menu, by their picture; the bits of CardListScreen.menu_entries */
enum ListMenuEntry
{
    LIST_MENU_MOVE_CARD = 0,
    LIST_MENU_EDIT_DECK = 1,
    /* the first two in a duel's list that is put in order */
    LIST_MENU_MOVE_UP = 0,
    LIST_MENU_MOVE_DOWN = 1,
    LIST_MENU_CHOOSE = 2,
    LIST_MENU_GROUPS = 3,
    LIST_MENU_SORT = 4,
    LIST_MENU_PICTURES = 5, /* pictures or names */
    LIST_MENU_FINISH = 6,
    LIST_MENU_DECK_PARTS = 7,
    LIST_MENU_DECKS = 8,
    LIST_MENU_COPY_DECK = 9,
    LIST_MENU_ERASE_DECK = 10,
    LIST_MENU_NAME_DECK = 11,
    LIST_MENU_CARD_SETTINGS = 12,
    LIST_MENU_LEAVE = 13,
    LIST_MENU_LOOK_AT_FIELD = 14,
    LIST_MENU_RESTORE_ORDER = 15,
};
typedef enum ListMenuEntry ListMenuEntry8 __attribute__((mode(QI)));

struct CardListScreen
{
    u16 bg_maps[3][32][32];        /* three 32x32 BG screen maps (u16 cells); the code writes single cells */
    void (*vblank_callback)(void); /* SysState's, which the screen replaced */
    struct CardListScroll scroll[2];
    u8 no_groups:1;
    enum CardListView view:4;
    DeckPart16 deck_part:4;
    u8 b_pressed:1;
    u8 r_pressed:1;
    u16 b_held_frames:7 __attribute__((packed));
    u16 r_held_frames:7 __attribute__((packed));
    u32 unused_180C_25:7;
    void (*draw_entry)(s32 x, s32 y, struct CardListEntry *entry);
    void (*draw_empty_text)(u32);
    u8 rows_blended:1;
    CardListMode8 mode:5;
    u8 unused_1818_6:2;
    u8 unused_1819[3];
    u32 menu_entries; /* a bit per entry the menu shows, by its number */
    ListMenuEntry8 menu_entry:5;
    u16 menu_entry_count:5 __attribute__((packed));
    u16 box_choice:4;
    u16 has_menu_halves:1;
    u8 lower_menu_half:1;
    u8 related_shown:1;   /* the menu has "Related Cards" */
    u8 button_copy:1;     /* LoadListButton loads into the one of the two places not shown */
    u8 deck:4;            /* the deck being edited */
    u8 deck_list_shown:1; /* the names of the decks instead of the first list */
    u16 copy_to:4;        /* the deck it is copied to (AskCopyDeck) */
    u16 unused_1822_11:5;
    u8 unused_1824[4];
    char deck_names[8][18]; /* those one can copy to */
    const char *deck_choices[8];
    /* a name longer than the screen moves past (ScrollLongName) */
    u16 name_scrolls:1;
    u16 name_column:6;                   /* the last one that came in */
    u16 name_scroll:9;                   /* in pixels */
    u8 name_width;                       /* in tiles, with the gap behind it */
    u16 card:12 __attribute__((packed)); /* the one whose picture is shown */
    u16 motion_frame:8;
    s8 picture_place:1; /* in VRAM, one is for the card before */
    u8 unused_18DC_13:3;
    u16 card_motion; /* enum CardMotion, and CARD_FLYING */
    /* of the card that flies: eighths of a pixel in each frame (CARD_FLIGHT_SPEED), and CARD_FLIGHT_BACK */
    u16 flight_speed_x;
    u16 flight_speed_y;
    u8 text_drawn:1; /* the popup text is ready */
    u8 popup_shown:1;
    u8 unused_18E4_2:6;
    u8 unused_18E5[1];
    u16 text_lines;
    u16 text_line;
    u8 popup_darkness:4;
    u8 unused_18EA_4:4;
    u8 unused_18EB[1];
    u16 scroll_bar_entry;
    u16 text_box_shown:1;
    u16 option_picker_shown:1;
    u16 unused_18EE_2:1;
    u16 adding_related:1; /* one a frame (AddNextRelatedCard) */
    /* RELATED_CARD: the list they go to, whether to the side deck, the card whose related cards are added */
    u32 related_card:14 __attribute__((packed));
    u8 unused_18F0_2:6;
    u8 unused_18F1[3];
    struct RelatedCards *related;
    u8 related_index:4;
    u8 related_count:4;    /* those of them with cards in the list */
    u8 related_indices[5]; /* and which they are */
    u8 unused_18FE[3];
    u8 box_step;
    u8 box_frame;
    enum Dorm dorm:2;
    u8 unused_1903_2:6;
    u8 unused_1904[4];
};
ASSERT_SIZE(CardListScreen, 0x1908);

extern struct CardListScreen CardListScreen;

/* CardListScreen.related_card */
#define RELATED_CARD(side, to, card) ((side) << 13 | (to) << 12 | (card))
#define RELATED_CARD_SIDE(whose)     ((whose) >> 13)
#define RELATED_CARD_NUMBER(whose)   ((whose) & 0xFFF)

#endif
