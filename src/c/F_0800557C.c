#include "global.h"
#include "structs/TextState.h"
#include "structs/Duelist.h"
#include "structs/DeckPool.h"
u16 CardIdToNumber(u32 id);
void F_0800F9DC(u32 player, u32 card);
void F_08010270(u32 player);
void F_08010060(u32 player, u32 zone);
void JustReturnsToo(void);

struct DeckEntry
{
    u16 card_id;
    s32 count;
};

/* fills and shuffles a player's deck */
void F_0800557C(u32 player, const struct DeckEntry *cards, s32 count) {
    s32 i, j;

    Duelist[player].slots_used = 0;
    for (i = 0; i < count; i++) {
        for (j = 0; j < cards[i].count; j++) {
            u16 card = CardIdToNumber(cards[i].card_id);

            if (card != 0) F_0800F9DC(player, card);
        }
    }
    F_08010270(player);
    F_08010060(player, 8);
    JustReturnsToo();
}
