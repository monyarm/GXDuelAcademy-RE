#include "global.h"
#include "structs/Duelist.h"

#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"

s32 ConditionFoolishBurial(struct CardEffectArgs *args, u32 a1) {
    if (ConditionSendToGraveyard(args, a1) == 0 || Duelist[args->player].deck_count == 0) {
        return 0;
    } else {
        return 1;
    }
}
