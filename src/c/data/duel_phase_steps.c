#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/steps.h"

u16 FadeInDuelResultsStep(void);
u16 RunDuelResultsStep(void);
u16 FadeOutDuelResultsStep(void);
u16 LeaveDuelResultsStep(void);
u16 BeginTurn(void);
u16 RunDrawPhase(void);
u16 RunStandbyPhase(void);
u16 RunAiMainPhase1(void);
u16 RunAiBattlePhase(void);
u16 RunAiMainPhase2(void);
u16 RunAiEndPhase(void);
u16 RunEndPhase(void);
u16 FinishTurn(void);
u16 StartDuelPhases(void);
u16 RunDuelOpening(void);
u16 RunMainAndBattlePhases(void);
u16 RunOpponentTurn(void);
u16 FinishDuel(void);
u16 StartDemoDuelScript(void);
u16 RunDemoDuelScript(void);
u16 EndDemoDuel(void);

/* RunDuelEnd */
const StepFunc duel_end_steps[] = {
    FadeInDuelResultsStep, RunDuelResultsStep, FadeOutDuelResultsStep, LeaveDuelResultsStep, NULL,
};

/* the event of each row of the activation settings, whose bit of the settings word it sets */
const u16 activation_setting_events[] = {
    DRAW_PHASE,
    STANDBY_PHASE,
    MAIN_PHASE_END,
    BATTLE_PHASE_END,
    END_PHASE,
    CARD_EFFECT_EVENT_SUMMONED,
    CARD_EFFECT_EVENT_FLIP_SUMMONED,
    CARD_EFFECT_EVENT_SPECIAL_SUMMONED,
    CARD_EFFECT_EVENT_MONSTER_SET,
    CARD_EFFECT_EVENT_SPELL_TRAP_SET,
    CARD_EFFECT_EVENT_POSITION_CHANGED,
    CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
    CARD_EFFECT_EVENT_EQUIPPED,
    CARD_EFFECT_EVENT_ATTACK_DECLARED,
    CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION,
    CARD_EFFECT_EVENT_DAMAGE,
};

/* RunAiTurn */
const StepFunc ai_phase_steps[] = {
    BeginTurn,       RunDrawPhase,  RunStandbyPhase, RunAiMainPhase1, RunAiBattlePhase,
    RunAiMainPhase2, RunAiEndPhase, RunEndPhase,     FinishTurn,      NULL,
};

/* RunDuelFrame; behind its end lies a list no code uses */
const StepFunc duel_phase_steps[] = {
    StartDuelPhases,
    RunDuelOpening,
    BeginTurn,
    RunDrawPhase,
    RunStandbyPhase,
    RunMainAndBattlePhases,
    RunEndPhase,
    FinishTurn,
    RunOpponentTurn,
    FinishDuel,
    NULL,
    StartDemoDuelScript,
    RunDemoDuelScript,
    EndDemoDuel,
    NULL,
};
