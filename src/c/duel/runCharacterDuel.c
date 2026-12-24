#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const StepFunc character_duel_steps[];

/* counts what the feat needs five of, over all duels */
#define COUNT_FOR_FEAT(count, used, feat)               \
    if (count + used > 4) {                             \
        count = 5;                                      \
        SaveData.player.duel_feats |= DUEL_FEAT_##feat; \
    } else count += used
#define FEAT_IF_USED(used, feat) \
    if (Duelist[0].used) SaveData.player.duel_feats |= DUEL_FEAT_##feat

/* a duel against a character; at its end notes what the player did in it, for the shop's packs */
s32 RunCharacterDuel(void) {
    if (character_duel_steps[SysState.duel_step] != NULL) {
        if (character_duel_steps[SysState.duel_step]()) {
            SysState.duel_step++;
            SysState.duel_substep = 0;
        }
        return 0;
    }
    COUNT_FOR_FEAT(SaveData.player.monster_effects_used, Duelist[0].monster_effects_used, MONSTER_EFFECTS);
    FEAT_IF_USED(used_field_spell, FIELD_SPELL);
    FEAT_IF_USED(used_equip_spell, EQUIP_SPELL);
    FEAT_IF_USED(used_fusion_spell, FUSION_SPELL);
    FEAT_IF_USED(used_ritual_spell, RITUAL_SPELL);
    FEAT_IF_USED(used_continuous_spell, CONTINUOUS_SPELL);
    FEAT_IF_USED(used_continuous_trap, CONTINUOUS_TRAP);
    COUNT_FOR_FEAT(SaveData.player.normal_spells_used, Duelist[0].normal_spells_used, NORMAL_SPELLS);
    FEAT_IF_USED(used_quick_play_spell, QUICK_PLAY_SPELL);
    COUNT_FOR_FEAT(SaveData.player.normal_traps_used, Duelist[0].normal_traps_used, NORMAL_TRAPS);
    FEAT_IF_USED(used_counter_trap, COUNTER_TRAP);
    return 1;
}
