#include "global.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 EffectLimiterRemoval(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated) {
        for (i = 0; i <= 4; i++) {
            u32 location = TargetSelect.field[args->player][i];
            if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                QueueLinkCardOrZone(args->player, args->location, location, 4);
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_CARD_STATS), location);
            }
        }
    }
    return 0;
}
/* nothing refers to it */
s32 EffectNone(void) {
    return 0;
}
