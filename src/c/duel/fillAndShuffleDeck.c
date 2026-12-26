#include "global.h"
#include "structs/Duelist.h"
#include "structs/BaseDeck.h"
u16 CardIdToNumber(u32 id);
void AddDuelCard(u32 player, u32 card);
void FillDecks(u32 player);
void ShuffleDeck(u32 player, u32 rounds);
void JustReturnsToo(void);

void FillAndShuffleDeck(u32 player, const struct BaseDeckCard *cards, s32 count) {
    s32 i, j;

    Duelist[player].slots_used = 0;
    for (i = 0; i < count; i++) {
        for (j = 0; j < cards[i].copies; j++) {
            u16 card = CardIdToNumber(cards[i].id);

            if (card != 0) AddDuelCard(player, card);
        }
    }
    FillDecks(player);
    ShuffleDeck(player, 8);
    JustReturnsToo();
}
