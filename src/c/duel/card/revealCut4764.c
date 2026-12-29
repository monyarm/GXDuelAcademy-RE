#include "global.h"
#include "card_ids.h"
#include "structs/CardStats.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

void QueueShowSummonFromHand(u32 player, u32 location);
extern const u32 card_stats[];
extern const u16 card_number_to_id[];

/* turns a set card 4764 face-up when a Spell Card targets it; 1 when it does */
s32 RevealCut4764(struct CardEffectArgs *args, u16 location) {
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(args->location).card]) != TYPE_SPELL) return 0;
    if (LOCATION_CARD(location).face_up) return 0;
    if (!LOCATION_CARD(location).defense_position) return 0;
    if (card_number_to_id[LOCATION_CARD(location).card] != CARD_ORD_4764) return 0;
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_FLIP_CARD), location);
    QueueShowSummonFromHand(args->player, location);
    return 1;
}
