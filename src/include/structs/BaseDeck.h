#ifndef BASE_DECK_H
#define BASE_DECK_H

/* The decks of src/data/decks/story: the presets of some duels, and what each character always has in the deck
   BuildFittedDeck makes for them. */
struct BaseDeckCard
{
    u16 id;
    s32 copies;
};
ASSERT_SIZE(BaseDeckCard, 8);

struct BaseDeck
{
    const struct BaseDeckCard *cards; /* NULL without a deck of their own */
    u16 count;
    u32 unused_8; /* 0 in all */
};
ASSERT_SIZE(BaseDeck, 0xC);

extern const struct BaseDeck character_base_decks[]; /* by enum Character */

void FillAndShuffleDeck(u32 player, const struct BaseDeckCard *cards, s32 count);

#endif
