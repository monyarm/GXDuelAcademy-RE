#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 EffectEquip(struct CardEffectArgs *args, u32 target);
s32 EffectMaskOfTheAccursed(struct CardEffectArgs *args, u32 target) {
    if (!args->negated) {
        if (!(args->event == STANDBY_PHASE && args->origin == ORIGIN_FACE_UP))
            return EffectEquip(args, target);
        {
            u16 linked = LOCATION_CARD(args->location).link_target;
            InflictDamage(LOCATION_PLAYER(LOCATION_CARD(linked).zone), 500);
        }
    }
    return 0;
}
