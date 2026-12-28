#include "global.h"
#include "game/steps.h"

u16 AiEnterMainPhase(void);
u16 ClearAiWork(void);
u16 RunAiMainPhase1Step(void);
u16 RunAiMainPhase2Spells(void);
u16 RunAiEndPhaseStep(void);

/* RunAiMainPhase1 */
const StepFunc ai_main_phase_1_steps[] = {AiEnterMainPhase, RunAiMainPhase1Step, NULL};

/* RunAiMainPhase2 */
const StepFunc ai_main_phase_2_steps[] = {ClearAiWork, RunAiMainPhase2Spells, NULL};

/* RunAiEndPhase */
const StepFunc ai_end_phase_steps[] = {RunAiEndPhaseStep, NULL};
