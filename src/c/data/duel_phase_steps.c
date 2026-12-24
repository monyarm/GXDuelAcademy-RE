#include "global.h"
#include "structs/CardEffectArgs.h"
#include "game/steps.h"

u16 FadeInDuelResultsStep(void);
u16 RunDuelResultsStep(void);
u16 FadeOutDuelResultsStep(void);
u16 LeaveDuelResultsStep(void);
u16 F_08064B20(void);
u16 F_08063DC0(void);
u16 F_080652C0(void);
u16 RunAiMainPhase1(void);
u16 F_08071E94(void);
u16 RunAiMainPhase2(void);
u16 RunAiEndPhase(void);
u16 F_08064388(void);
u16 F_08065BF8(void);
u16 StartDuelPhases(void);
u16 F_08022C90(void);
u16 StateMachineBattlePhase(void);
u16 EndTurn(void);
u16 FinishDuel(void);
u16 F_080048A8(void);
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

/* F_08021F80 */
const StepFunc ai_phase_steps[] = {
    F_08064B20,      F_08063DC0,    F_080652C0, RunAiMainPhase1, F_08071E94,
    RunAiMainPhase2, RunAiEndPhase, F_08064388, F_08065BF8,      NULL,
};

/* RunDuelFrame; behind its end lies a list no code uses */
const StepFunc duel_phase_steps[] = {
    StartDuelPhases,   F_08022C90,  F_08064B20, F_08063DC0, F_080652C0, StateMachineBattlePhase,
    F_08064388,        F_08065BF8,  EndTurn,    FinishDuel, NULL,       F_080048A8,
    RunDemoDuelScript, EndDemoDuel, NULL,
};
