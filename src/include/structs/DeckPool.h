#ifndef DECK_POOL_H
#define DECK_POOL_H

/* A deck card (8 bytes; tools/format_decks.py) */
struct DeckCard
{
    u16 ordinal;
    u16 meta;               /* low byte: AI tag */
    u16 copies;
    u16 unk_6;
}; /* size 0x8 */

/* A deck (tools/format_decks.py) */
struct Deck
{
    u16 unk_0;
    u16 unk_2;
    u32 unk_4;
    const struct DeckCard *cards;
    u32 card_count;
    const struct DeckCard *unk_10;
    u32 unk_14;             /* entries of unk_10 */
}; /* size 0x18 */

/* One deck_pool_table entry (ROM; tools/format_decks.py tsize/tier) */
struct DeckPoolEntry
{
    const struct Deck *deck;
    u32 unk_4;              /* tsize (_F_0807A030) */
    u32 unk_8;              /* tier */
    u32 unk_C;              /* _F_08079ED0 reads it as a byte */
    u32 unk_10;
}; /* size 0x14 */

extern const struct DeckPoolEntry deck_pool_table[];

#endif
