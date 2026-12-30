#ifndef TRUNK_SCREEN_H
#define TRUNK_SCREEN_H

#include "structs/CardListScreen.h"

/* the menu of the trunk's list */
enum TrunkMenuEntry
{
    TRUNK_MENU_EDIT_DECK = 0,
    TRUNK_MENU_REMOVE_MISSING = 1, /* the copies in the deck that the trunk no longer has */
    TRUNK_MENU_LEAVE = 2,
    TRUNK_MENU_CANCELLED = 3,
};
typedef enum TrunkMenuEntry TrunkMenuEntry16 __attribute__((mode(HI)));

/* the trunk's card list */
struct TrunkScreen
{
    u8 detail_shown:1;
    u8 small_deck_box:1; /* the deck has under 40 cards */
    TrunkMenuEntry16 menu_choice:8 __attribute__((packed));
    /* the deck editor's list state, saved when it opens (RunTrunkDeckEditor) */
    u16 saved_group:2 __attribute__((packed));
    u16 saved_scroll_top:12 __attribute__((packed));
    u8 saved_scroll_cursor:4;
    CardListMode16 step:8 __attribute__((packed));
    u16 box_step:8;
    u16 unused_4_12:4;
    u8 unused_6[2];
};
ASSERT_SIZE(TrunkScreen, 8);

extern struct TrunkScreen TrunkScreen;

#endif
