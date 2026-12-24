#include "global.h"
#include "game/ai_steps.h"

u16 HasMonsterThatCanAttack(s32 player);

/* without a monster to attack with, the Battle Phase and Main Phase 2 are left out */
DEFINE_RUN_AI_STEPS(RunAiMainPhase1, ai_main_phase_1_steps,
                    if (!HasMonsterThatCanAttack(1)) AiState.phase += 2)
