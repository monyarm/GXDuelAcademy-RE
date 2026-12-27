#ifndef PACK_OPENING_H
#define PACK_OPENING_H

#include "game/objanime.h"
#include "packs.h"
#include "structs/PackHeader.h"
#include "structs/ShopState.h"

struct OpenedCard
{
    u8 pack:6;
    u16 rarity:3;
    u32 card:13;
    u32 count:10; /* copies of it opened (SortOpenedCards) */
};

#define MAX_OPENED_CARDS (SHOP_BASKET_MAX * MAX_CARDS_PER_PACK)

/* the screen that opens a booster pack */
struct PackOpening
{
    struct OpenedCard cards[MAX_OPENED_CARDS];
    u16 card_count;
    u16 unk_1736;
    u8 unk_1738[8];
    u16 percent_collected[PACK_COUNT]; /* of the cards of each opened pack */
    u8 pack;                   /* whose cards are listed, PACK_COUNT for all */
    u8 unk_17A1[3];
    u8 single_pack:1;
    u8 picture_set:1; /* the set of tiles the shown picture uses; the next one goes to the other */
    u8 unk_17A4_2:6;
    u8 settings_open:1;
    u16 list_step:8 __attribute__((packed));
    u32 scroll_x:8;
    u16 unk_17A4_25:8 __attribute__((packed));
    u8 unk_17A8_1:7;
    u8 unk_17A9;
    u16 animation_timer; /* pack opening background animation timer */
    u8 card_action_step;
    u8 step;
    u8 unk_17AE[2];
    struct ObjAnime glows[5];
};

extern struct PackOpening PackOpening;

#endif
