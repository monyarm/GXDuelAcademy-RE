#include "global.h"
#include "structs/MapMenu.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

extern const u32 card_stats[];

/* five monsters in the player's Graveyard, some of which can be taken back */
s32 ConditionBackupSoldier(struct CardEffectArgs *args, u32 a1) {
    s32 monsters = 0;
    s32 i;

    for (i = 0; i < Duelist[args->player].graveyard_count; i++) {
        u32 card = LOCATION_CARD(Duelist[args->player].graveyard[i]).card;

        if (CARD_STATS_IS_MONSTER(card_stats[card])) monsters++;
        if (monsters > 4) return (u16)ConditionDeckHasMatch(args, a1);
    }
    return 0;
}
