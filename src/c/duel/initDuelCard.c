#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"

#define CARD Duelist[player].cards[slot]

/* gives a card at the start of a duel the values printed on it */
void InitDuelCard(s32 player, s32 slot) {
    s32 number = CARD.card;
    const u32 *table = card_stats;
    const u32 *stats = &table[number];

    CARD.race = CARD_STATS_RACE(*stats);
    switch (CARD.race) {
        case TYPE_SPELL:
            CARD.attribute = 0;
            break;
        case TYPE_TRAP:
            CARD.attribute = 1;
            break;
        default:
            CARD.atk = (FIELD(*stats, 9, 9)) * 10;
            CARD.def = (*stats & 0x1FF) * 10;
            CARD.race = CARD_STATS_RACE(*stats);
            CARD.attribute = CARD_STATS_ATTRIBUTE(*stats);
            CARD.level = CARD_STATS_LEVEL(*stats);
            break;
    }
    CARD.flags[0] = 0;
    CARD.flags[1] = 0;
    CARD.flags[2] = 0;
    CARD.flags[3] = 0;
}
