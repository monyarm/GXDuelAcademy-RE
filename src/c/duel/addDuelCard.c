#include "global.h"
#include "structs/Duelist.h"

void AddDuelCard(u32 player, u16 card) {
    if (card) Duelist[player].cards[Duelist[player].slots_used++].card = card;
}
