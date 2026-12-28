#ifndef TRUNK_SCREEN_H
#define TRUNK_SCREEN_H

/* the trunk's card list */
struct TrunkScreen
{
    u8 detail_shown:1;
    u8 small_deck_box:1; /* the deck has under 40 cards */
    u8 menu_choice:6; /* of the deck menu, applied in RunTrunkDeckMenu */
    u8 unk_1[2];      /* byte 1 bits 2-3 and bits 4-7 + byte 2: saved group, scroll top */
    u8 scroll_cursor:4;
    u16 step:8 __attribute__((packed));
    u16 box_step:8;
    u16 unused_4_12:4;
    u8 unused_6[2];
};

extern struct TrunkScreen TrunkScreen;

#endif
