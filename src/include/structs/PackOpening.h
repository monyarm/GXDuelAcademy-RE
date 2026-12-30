#ifndef PACK_OPENING_H
#define PACK_OPENING_H

#include "game/objanime.h"
#include "packs.h"
#include "structs/CardListScreen.h"
#include "structs/PackHeader.h"
#include "structs/ShopState.h"

struct OpenedCard
{
    u8 pack:6;
    u16 rarity:3;
    u32 card:13;
    u32 count:10; /* copies of it opened (SortOpenedCards) */
};

#define NO_GLOW          5
#define MENU_CANCELLED   16
#define SORT_CANCELLED   12
#define MAX_OPENED_CARDS (SHOP_BASKET_MAX * MAX_CARDS_PER_PACK)

/* PackOpening.animation_state while the packs are opened (RunPackOpeningAnimation) */
enum PackOpeningState
{
    PACK_OPENING_START, /* the briefcase comes in */
    PACK_OPENING_LOAD_PACK,
    PACK_OPENING_PACK_COMES,
    PACK_OPENING_MOVE_CARDS, /* to make room for the next one */
    PACK_OPENING_CARD_COMES,
    PACK_OPENING_PACK_GOES,
};

/* PackOpening.animation_state in the list of the cards: the packs' pictures move */
enum PackListTurn
{
    PACK_LIST_STILL,
    PACK_LIST_TO_PREVIOUS,
    PACK_LIST_TO_NEXT,
};

/* the screen that opens a booster pack */
struct PackOpening
{
    struct OpenedCard cards[MAX_OPENED_CARDS];
    u16 card_count;
    u16 glow_slots[5]; /* the glows each of the last five cards took, newest first, or NO_GLOW */
    u16 percent_collected[PACK_COUNT]; /* of the cards of each opened pack */
    u8 pack;                           /* whose cards are listed, PACK_COUNT for all */
    u8 unused_17A1[1];
    u16 current_card; /* index of the card shown now in the opening sequence */
    u8 single_pack:1;
    u8 picture_set:1; /* the set of tiles the shown picture uses; the next one goes to the other */
    u8 box_choice:5;  /* in the menu or the sort box, or MENU_CANCELLED, SORT_CANCELLED */
    u8 sort_descending:1;
    u8 settings_open:1;
    CardListMode16 mode:8 __attribute__((packed));
    u32 scroll_x:8;
    u16 animation_state:8 __attribute__((packed)); /* the pack opening animation or list scroll step */
    u8 unused_17A8_1:7;
    u8 unused_17A9;
    u16 animation_timer; /* pack opening background animation timer */
    u8 card_action_step;
    u8 step;
    u8 unused_17AE[2];
    struct ObjAnime glows[5];
};

extern struct PackOpening PackOpening;

#endif
