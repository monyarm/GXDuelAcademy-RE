#include "global.h"
#include "structs/TextState.h"
#include "structs/Duelist.h"
#include "structs/DeckPool.h"
u16 CardIdToNumber(u32 id);
void AddDuelCard(u32 player, u32 card);
void FillDecks(u32 player);
void ShuffleDeck(u32 player, u32 rounds);
void JustReturnsToo(void);

struct DeckEntry
{
    u16 card_id;
    s32 count;
};

void FillAndShuffleDeck(u32 player, const struct DeckEntry *cards, s32 count) {
    s32 i, j;

    Duelist[player].slots_used = 0;
    for (i = 0; i < count; i++) {
        for (j = 0; j < cards[i].count; j++) {
            u16 card = CardIdToNumber(cards[i].card_id);

            if (card != 0) AddDuelCard(player, card);
        }
    }
    FillDecks(player);
    ShuffleDeck(player, 8);
    JustReturnsToo();
}
