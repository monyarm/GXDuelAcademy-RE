#include "global.h"
#include "structs/SaveData.h"

u16 GetCardLimit(u16 card);
s32 CountCardInMainDeck(u32 deck, u32 card);
s32 CountCardInSideDeck(u32 deck, u32 card);
s32 CountCardInFusionDeck(u32 deck, u32 card);

/* returns 1 when one of the `cards` is there more often than the ban list allows; 0 is a card it does not list */
#define CHECK_CARDS(cards, copies)           \
    for (i = 0; i < count; i++) {            \
        card = (cards)[i];                   \
        limit = GetCardLimit(card);          \
        if (limit != 0) {                    \
            found = copies;                  \
            switch (limit) {                 \
                case 2:                      \
                    if (found > 1) return 1; \
                    break;                   \
                case 1:                      \
                    return 1;                \
                case 3:                      \
                    if (found > 2) return 1; \
                    break;                   \
            }                                \
        }                                    \
    }

s32 DeckExceedsCardLimits(u16 deck) {
    s32 i, count;
    u16 card, limit, found;

    count = SaveData.decks[deck].main_count;
    CHECK_CARDS(SaveData.main_decks[deck], CountCardInMainDeck(deck, card) + CountCardInSideDeck(deck, card))
    count = SaveData.decks[deck].side_count;
    CHECK_CARDS(SaveData.side_decks[deck], CountCardInSideDeck(deck, card))
    count = SaveData.decks[deck].fusion_count;
    CHECK_CARDS(SaveData.fusion_decks[deck], CountCardInFusionDeck(deck, card))
    return 0;
}
