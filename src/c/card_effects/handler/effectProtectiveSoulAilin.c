#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 EffectUnion(struct CardEffectArgs *args, u32 target);
s32 EffectProtectiveSoulAilin(struct CardEffectArgs *args, u32 target) {
    switch (args->origin) {
        case ORIGIN_FACE_UP:
            switch (args->targets[0]) {
                case 0:
                    QueueUseOncePerTurnEffect(args->location);
                    ChangeBattlePosition(args->player, LOCATION_CARD(args->location).link_target, 0, 0);
                    break;
                case 1:
                    return EffectUnion(args, target);
            }
            break;
        case ORIGIN_MONSTER:
            return EffectUnion(args, target);
    }
    return 0;
}
