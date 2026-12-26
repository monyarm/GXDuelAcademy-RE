#include "global.h"
#include "characters.h"
#include "structs/BaseDeck.h"
#include "structs/DeckStats.h"

void GetDeckStats(s32, struct DeckStats *);
void AddCounterCards(struct DeckStats *);
void FillDeckWithRandomMonsters(s32, struct DeckStats *, s32);
void DropCardsOverLimit(s32);

/* a character's deck: their own cards, cards against the player's deck and random monsters */
void BuildFittedDeck(enum Character character) {
    struct DeckStats stats;

    FillAndShuffleDeck(1, character_base_decks[character].cards, character_base_decks[character].count);
    GetDeckStats(0, &stats);
    AddCounterCards(&stats);
    FillDeckWithRandomMonsters(1, &stats, character);
    DropCardsOverLimit(character);
    FillDeckWithRandomMonsters(1, &stats, character);
}
