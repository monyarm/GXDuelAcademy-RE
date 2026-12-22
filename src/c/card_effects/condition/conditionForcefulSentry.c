#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by #4848; #5546; The Forceful Sentry */
s32 ConditionForcefulSentry(struct CardEffectArgs *args) {
    u8 count = Duelist[OPPONENT(args->player)].hand_count;
    return count != 0;
}
