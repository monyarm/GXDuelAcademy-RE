#include "global.h"
#include "game/card.h"
#include "structs/CardStats.h"
#include "structs/SaveData.h"

void FastClearMemory(void *dst, s32 size);

#define COUNT_CARDS(cards, count)                                       \
    for (i = 0; i < SaveData.decks[deck].count; i++) {                  \
        s32 card = SaveData.cards[deck][i];                             \
                                                                        \
        in_deck[card]++;                                                \
        if (counts[card] < in_deck[card]) counts[card] = in_deck[card]; \
    }

/* `counts` gets the most copies of each card that one saved deck has */
void CountCardsInDecks(u16 *counts) {
    u16 in_deck[card_total_number + 1];
    s32 deck, i;

    FastClearMemory(counts, (card_total_number + 1) * 2);
    for (deck = 0; deck < 8; deck++) {
        FastClearMemory(in_deck, (card_total_number + 1) * 2);
        COUNT_CARDS(main_decks, main_count)
        COUNT_CARDS(side_decks, side_count)
        COUNT_CARDS(fusion_decks, fusion_count)
    }
}
