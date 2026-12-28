#include "global.h"
#include "game/steps.h"

u16 BeginBattlePhaseStep(void);
u16 StateMachineDuelPhases(void);
u16 DeclareAttack(void);
u16 ResolveAttackDeclaration(void);
u16 StartBattle(void);
u16 RunBattle(void);
u16 HandleAttackAgain(void);
u16 TriggerBattlePhaseEvent(void);
u16 FinishBattle(void);
u16 ResolveBattleStart(void);
u16 ResolveBeforeDamageCalculation(void);
u16 ResolveBattleDamage(void);
u16 ResolveAfterDamageCalculation(void);
u16 ResolveBattleDestruction(void);
u16 ResolveEndOfBattle(void);

/* RunBattlePhaseSteps */
const StepFunc battle_phase_steps[] = {
    BeginBattlePhaseStep, StateMachineDuelPhases,
    DeclareAttack,        ResolveAttackDeclaration,
    StartBattle,          RunBattle,
    HandleAttackAgain,    TriggerBattlePhaseEvent,
    FinishBattle,         NULL,
};

/* RunBattleSteps */
const StepFunc battle_steps[] = {
    ResolveBattleStart,
    ResolveBeforeDamageCalculation,
    ResolveBattleDamage,
    ResolveAfterDamageCalculation,
    ResolveBattleDestruction,
    ResolveEndOfBattle,
    NULL,
};
