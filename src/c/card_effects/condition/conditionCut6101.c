#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"

u32 ConditionGraveyardHasMonster(struct CardEffectArgs *args, u32 target);

/* cut card 6101 (Dark Mimic LV1) */
s32 ConditionCut6101(struct CardEffectArgs *args, u32 target) {
    switch (args->event) {
        case STANDBY_PHASE:
            if (args->origin != ORIGIN_MONSTER) return 0;
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_MONSTER) return 0;
            if (!LOCATION_CARD(args->location).face_up) return 0;
            return (u16)ConditionGraveyardHasMonster(args, target);
        case CARD_EFFECT_EVENT_FLIP_SUMMONED:
        case CARD_EFFECT_EVENT_POSITION_CHANGED:
            return 1;
    }
    return 0;
}
