#include "global.h"
#include "game/steps.h"

u16 BeginBattlePhaseStep(void);
u16 StateMachineDuelPhases(void);
u16 F_080626DC(void);
u16 F_08062E78(void);
u16 F_08063358(void);
u16 F_08063548(void);
u16 F_0806359C(void);
u16 TriggerBattlePhaseEvent(void);
u16 F_08063B18(void);
u16 F_08066B24(void);
u16 F_080674DC(void);
u16 F_08067E60(void);
u16 F_08069334(void);
u16 F_0806948C(void);
u16 F_08069E50(void);

/* RunBattlePhaseSteps */
const StepFunc battle_phase_steps[] = {
    BeginBattlePhaseStep, StateMachineDuelPhases,
    F_080626DC,           F_08062E78,
    F_08063358,           F_08063548,
    F_0806359C,           TriggerBattlePhaseEvent,
    F_08063B18,           NULL,
};

/* RunBattleSteps */
const StepFunc battle_steps[] = {
    F_08066B24, F_080674DC, F_08067E60, F_08069334, F_0806948C, F_08069E50, NULL,
};
