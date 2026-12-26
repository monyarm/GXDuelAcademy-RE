#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, u32 kind, u32 except);

/* in the opponent's turn, when a Spell Card is activated (not cut card 5246) */
s32 ConditionMaryokutai(struct CardEffectArgs *args, struct CardEffectArgs *link) {
    register u32 location asm("r0");
    if (DUEL_FIELD->select.turn_player == args->player) return 0;
    if (link == NULL) return 0;
    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(link->location).card]) != TYPE_SPELL) return 0;
    if (*(card_number_to_id + LOCATION_CARD(link->location).card) == CARD_ORD_5246) return 0;
    asm("mov r3, %1\n\tldrh r3, [r3, #0]\n\tlsl r2, r3, #23\n\tlsr %0, r2, #24" : "=r"(location) : "r"(args));
    {
        u32 copy = location;
        if (!CanTributeCard(location, 3, copy)) return 0;
    }
    return 1;
}
