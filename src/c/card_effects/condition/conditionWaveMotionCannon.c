#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 ConditionWaveMotionCannon(struct CardEffectArgs *args, u32 target, s32 unused1, s32 unused2) {
    if (args->origin == ORIGIN_FACE_UP) {
        if (LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
            LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP)
            return (u16)ConditionSendToGraveyard(args, target);
    }
    return 1;
}
