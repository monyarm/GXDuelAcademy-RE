#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionEmbodimentOfApophis(struct CardEffectArgs *args, u32 target) {
    u32 phase = DUEL_FIELD->select.phase;
    if (phase != 2 && phase != 4) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return 0;
    return (u16)ConditionOnSummon(args, target);
}
