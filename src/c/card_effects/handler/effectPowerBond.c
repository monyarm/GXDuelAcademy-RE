#include "global.h"
#include "game/duel.h"
#include "game/fusion_effect.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 EffectFusionSummon(struct CardEffectArgs *args);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, u32 kind);

/* a Fusion Summon whose monster gets the ATK of Power Bond, and which costs its player at the End Phase */
EffectHandlerStep16 EffectPowerBond(struct CardEffectArgs *args) {
    s32 step = EffectFusionSummon(args);

    if (step == EFFECT_HANDLER_STEP_SUMMONED) {
        COUNT_FUSION_SUMMON();
        QueueLinkCardOrZone(args->player, args->location, EffectContext.monster_to_summon,
                            CARD_LINK_POWER_BOND);
        Duelist[args->player].power_bond_monsters[Duelist[args->player].power_bond_count++] =
            EffectContext.monster_to_summon;
        return EFFECT_HANDLER_STEP_DONE;
    }
    return step;
}
