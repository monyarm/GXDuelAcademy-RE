#include "global.h"
#include "structs/PackOpening.h"

void AddCopiesToTrunk(u32 card, u32 count);
void UpdateHeadChecksum(void);

void AddOpenedCardsToTrunk(void) {
    s32 i;

    for (i = 0; i < PackOpening.card_count; i++)
        AddCopiesToTrunk(PackOpening.cards[i].card, PackOpening.cards[i].count);
    UpdateHeadChecksum();
}
