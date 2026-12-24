#ifndef GAME_DECK_H
#define GAME_DECK_H

#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* takes the first copy out of a saved deck and returns 1; goes on where there is none */
#define REMOVE_FROM_DECK(cards, count, deck, card)                     \
    for (i = 0; i < SaveData.decks[deck].count; i++) {                 \
        if (SaveData.cards[deck][i] == card) {                         \
            SaveData.decks[deck].count--;                              \
            for (j = i; j < SaveData.decks[deck].count; j++)           \
                SaveData.cards[deck][j] = SaveData.cards[deck][j + 1]; \
            UpdateHeadChecksum();                                      \
            return 1;                                                  \
        }                                                              \
    }

#endif
