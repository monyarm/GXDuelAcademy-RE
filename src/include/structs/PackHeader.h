#ifndef PACK_HEADER_H
#define PACK_HEADER_H

/* the maximum number of cards a pack can hold in one opening (layout capacity) */
#define MAX_CARDS_PER_PACK 15

/* the cards of one rarity a pack can hold */
struct PackTier
{
    const u16 *cards; /* card ids */
    u32 count;
};

/* a booster pack (src/data/shop) */
struct PackHeader
{
    const struct PackTier *tiers; /* five, the commonest first */
    u16 cards_per_pack;
    u16 price;
    u16 restock_amount; /* packs that come in on a Monday (RestockPacks) */
    u16 restock_interval_weeks;
    u16 sold_per_day; /* to other students */
    u16 unused_E;
};

/* what a pack is, by its place in the shop (GetPackKind); each kind has its own rule for when it is for sale */
enum PackKind
{
    PACK_KIND_BASIC,
    PACK_KIND_COLLECTION, /* cards of one kind of effect, sold once the player has used such cards */
    PACK_KIND_EXPERT,     /* the Expert and Special packs */
    PACK_KIND_THEME,      /* sold for something in the story or a character's duels, on Saturdays only */
    PACK_KIND_GIFT,       /* Dorothy's */
    PACK_KIND_NONE,
};

extern const struct PackHeader pack_headers[];

#endif
