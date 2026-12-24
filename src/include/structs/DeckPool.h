#ifndef DECK_POOL_H
#define DECK_POOL_H

/* A deck card (8 bytes; tools/format_decks.py) */
struct DeckCard
{
    u16 ordinal;
    u8 player:1; /* whose card it is, in a deck_char_table deck */
    u8 unk_2_1:7;
    u8 unk_3;
    u16 copies;
    u16 unk_6;
};
ASSERT_SIZE(DeckCard, 0x8);

/* A deck (tools/format_decks.py) */
struct Deck
{
    u16 life_points[2]; /* by player */
    u32 time_limit;     /* in seconds */
    const struct DeckCard *cards;
    s32 card_count;
    const struct DeckCard *cards_2;
    u32 card_count_2;
};
ASSERT_SIZE(Deck, 0x18);

/* One deck_pool_table entry (ROM; tools/format_decks.py tsize/tier) */
struct DeckPoolEntry
{
    const struct Deck *deck;
    u32 size;
    u32 tier;
    u32 unk_C; /* RunMessageOverDuel reads it as a byte */
    u32 unk_10;
};
ASSERT_SIZE(DeckPoolEntry, 0x14);

/* One deck_char_table entry: the decks of the story, tutorial and timed duels */
struct CharacterDeck
{
    const struct Deck *deck;
    u32 script;
};

extern const struct DeckPoolEntry deck_pool_table[];
extern const struct CharacterDeck deck_char_table[];

#endif
