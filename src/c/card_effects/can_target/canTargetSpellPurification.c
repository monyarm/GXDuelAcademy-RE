#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetSpellPurification(struct CardEffectArgs *args, u16 target) {
    u16 location;
    const s32 *stats;
    s32 card;

    if (target == LOCATION_NONE) return 0;
    location = target;
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) return 0;
    if (LOCATION_CARD(location).zone != ZONE_SPELL_TRAP) return 0;
    stats = card_stats;
    card = LOCATION_CARD(location).card;
    if (CARD_STATS_RACE(stats[(u16)card]) != TYPE_SPELL) return 0;
    if (CARD_STATS_SUBTYPE(stats[LOCATION_CARD(location).card]) != SUBTYPE_CONTINUOUS) return 0;
    return LOCATION_CARD(location).face_up;
}
