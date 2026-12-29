#ifndef DECK_POOL_H
#define DECK_POOL_H

#include "game/duel.h"

/* a card of a deck; the fields after player say where a timed duel (a puzzle) starts with it */
struct DeckCard
{
    u16 id;
    u16 player:1;
    u16 zone:8; /* like DuelCard.zone */
    u16 zone_index:7;
    u8 face_up:1;
    u8 defense_position:1;
    u8 unused_4_2:6;
    u8 unused_5[3];
};
ASSERT_SIZE(DeckCard, 0x8);

/* an action queued at the start of a timed duel */
struct DeckAction
{
    Action16 action;
    u16 params[3];
};

/* A deck (tools/format_decks.py) */
struct Deck
{
    u16 life_points[2]; /* by player */
    u32 time_limit;     /* in seconds */
    const struct DeckCard *cards;
    s32 card_count;
    const struct DeckAction *start_actions;
    s32 start_action_count;
};
ASSERT_SIZE(Deck, 0x18);

/* One deck_pool_table entry (ROM; tools/format_decks.py tsize/tier) */
struct DeckPoolEntry
{
    const struct Deck *deck;
    u32 time_limit; /* in seconds */
    u32 tier;
    u32 draft_number; /* another numbering with gaps, 2 to 120; only the debug screen shows it */
    u32 number;       /* 1 to 100 */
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
