#include "global.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 ConditionCastleGate(struct CardEffectArgs *args, u32 a1) {

    if (LOCATION_CARD(args->location).face_up && !LOCATION_CARD(args->location).defense_position) {
        return (u16)ConditionOncePerTurn(args, a1);
    } else {
        return 0;
    }
}
