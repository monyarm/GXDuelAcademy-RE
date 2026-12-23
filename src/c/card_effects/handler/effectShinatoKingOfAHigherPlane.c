#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 GetOriginalAtk(u32 location);

s32 EffectShinatoKingOfAHigherPlane(struct CardEffectArgs *args) {
    if (!args->negated)
        if (args->sub_event == 3)
            if (args->unk_6 != 255) {
                s32 damage = GetOriginalAtk(args->unk_6);

                InflictDamage(OPPONENT(args->player), damage);
            }
    return 0;
}
