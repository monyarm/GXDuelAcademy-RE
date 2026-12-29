#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

void ClearCardFlag(u32 player, u32 slot, enum CardFlag flag);
void BreakCardLinks(u16 location);

/* the card's own values again, and no trace of how it was summoned or what it is linked to */
void ResetCardStats(s32 location) {
    u32 card = LOCATION_CARD(location).card;
    s32 slot, player;

    LOCATION_CARD(location).atk = CARD_STATS_ATK(card_stats[card]) * 10;
    LOCATION_CARD(location).def = CARD_STATS_DEF(card_stats[card]) * 10;
    LOCATION_CARD(location).race = CARD_STATS_RACE(card_stats[card]);
    LOCATION_CARD(location).attribute = CARD_STATS_ATTRIBUTE(card_stats[card]);
    LOCATION_CARD(location).level = CARD_STATS_LEVEL(card_stats[card]);
    slot = LOCATION_SLOT(location);
    player = LOCATION_PLAYER(location);
    ClearCardFlag(player, slot, CARD_FLAG_NORMAL_SUMMONED);
    ClearCardFlag(player, slot, CARD_FLAG_SPECIAL_SUMMONED);
    ClearCardFlag(player, slot, CARD_FLAG_REVIVED_BY_MONSTER_REBORN);
    ClearCardFlag(player, slot, CARD_FLAG_SUMMONED_FROM_GRAVEYARD);
    BreakCardLinks(location);
}
