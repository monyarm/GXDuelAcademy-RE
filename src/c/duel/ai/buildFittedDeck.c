#include "global.h"
#include "structs/DeckStats.h"

typedef struct
{
    u32 f0;
    u16 f4;
    u16 f6;
    u32 f8;
} T12;
extern T12 deck_story_table[];

void FillAndShuffleDeck(s32, s32, u16);
void GetDeckStats(s32, struct DeckStats *);
void AddCounterCards(struct DeckStats *);
void FillDeckWithRandomMonsters(s32, struct DeckStats *, s32);
void DropCardsOverLimit(s32);

void BuildFittedDeck(s32 duel) {
    struct DeckStats stats;

    FillAndShuffleDeck(1, deck_story_table[duel].f0, deck_story_table[duel].f4);
    GetDeckStats(0, &stats);
    AddCounterCards(&stats);
    FillDeckWithRandomMonsters(1, &stats, duel);
    DropCardsOverLimit(duel);
    FillDeckWithRandomMonsters(1, &stats, duel);
}
