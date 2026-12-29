#include "global.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/DuelField.h"

s32 RunAiSummon(void);
u16 RunAiMonsterActions(void);
u16 RunAiSpellActivation(s32 use_list_b);
u16 RunAiNormalSummon(void);
s32 CanActivateMonsterEffect(u32 player, u8 location);

enum AiMainPhaseStep
{
    AI_MAIN_SUMMON,
    AI_MAIN_MONSTER_ACTIONS,
    AI_MAIN_SPELLS,
    AI_MAIN_NORMAL_SUMMON,
    AI_MAIN_BEFORE_LAST_SPELLS,
    AI_MAIN_FIRST_TURN = 30,
    AI_MAIN_MONSTER_EFFECT = 50, /* nothing sets it */
    AI_MAIN_MONSTER_EFFECT_END,
    AI_MAIN_LAST_SPELLS = 100
};

static inline s32 EffectLocation(void) {
    return AiState.effect_location;
}

s32 RunAiMainPhase1Step(void) {
    switch (AiState.action_state) {
        case AI_MAIN_SUMMON:
            if (DUEL_FIELD->select.turn == 0) {
                AiState.action_state = AI_MAIN_FIRST_TURN;
                return 0;
            }
            if (!RunAiSummon()) return 0;
            AiState.action_state = AI_MAIN_LAST_SPELLS;
            AiState.action_substep = 0;
            return 0;
        case AI_MAIN_MONSTER_ACTIONS:
            if (RunAiMonsterActions()) {
                AiState.action_state = AI_MAIN_SUMMON;
                AiState.action_substep = 0;
            }
            return 0;
        case AI_MAIN_SPELLS:
            if (RunAiSpellActivation(0)) {
                AiState.action_state = AI_MAIN_SUMMON;
                AiState.action_substep = 0;
            }
            return 0;
        case AI_MAIN_NORMAL_SUMMON:
            if (!RunAiNormalSummon()) return 1;
            AiState.action_substep = 0;
            AiState.action_state = AI_MAIN_LAST_SPELLS;
            return 0;
        case AI_MAIN_FIRST_TURN:
            if (RunAiNormalSummon()) return 1;
            return 1;
        case AI_MAIN_MONSTER_EFFECT: {
            u16 location;

            if (LOCATION_CARD((u8)(location = AiState.effect_location)).zone ==
                    PLAYER_ZONE(1, ZONE_MONSTER) &&
                CanActivateMonsterEffect(1, EffectLocation()))
                return 1;
        }
        case AI_MAIN_MONSTER_EFFECT_END:
            AiState.action_substep = 0;
            AiState.action_state = AI_MAIN_LAST_SPELLS;
            return 0;
        case AI_MAIN_BEFORE_LAST_SPELLS:
            AiState.action_state = AI_MAIN_LAST_SPELLS;
        case AI_MAIN_LAST_SPELLS:
            if (!RunAiSpellActivation(1)) return 0;
            AiState.action_state = AI_MAIN_LAST_SPELLS;
            AiState.action_substep = 0;
            return 0;
        default:
            return 1;
    }
    return 0;
}
