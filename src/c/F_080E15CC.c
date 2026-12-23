#include "global.h"
#include "structs/TextState.h"
#include "structs/SaveData.h"
void AddCopiesToSavedDeck(u32 deck, u32 card, u32 copies);
void StrCopy(char *dst, const char *src);

struct StarterDeckCard
{
    u32 card;
    u32 copies;
};

extern const struct
{
    u32 deck;
    const struct StarterDeckCard *cards;
    s32 count;
    const char *name;
} starter_deck_table[4];

/* writes the starter decks into a new save */
void F_080E15CC(void) {
    u32 i;

    for (i = 0; i < 4; i++) {
        u32 deck = starter_deck_table[i].deck;
        const struct StarterDeckCard *cards = starter_deck_table[i].cards;
        s32 count = starter_deck_table[i].count;
        const char *name = starter_deck_table[i].name;
        s32 j;

        for (j = 0; j < count; j++) AddCopiesToSavedDeck(deck, cards[j].card, cards[j].copies);
        StrCopy(SaveData.decks[deck].name, name);
    }
}
