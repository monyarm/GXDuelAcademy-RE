#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"

u16 StartCharacterDuel(void);
u16 PlayCharacterDuel(void);
u16 EndCharacterDuel(void);
u16 StartExamDuel(void);
u16 PlayExamDuel(void);
u16 RunDuelEndStep(void);
u16 SetUpScriptedDuel(void);
u16 PlayPoolDuel(void);
u16 EndPoolDuel(void);
u16 SetUpStoryDuel(void);
u16 PlayDemoDuel(void);
u16 FadeOutDuelDisplayStep(void);
u16 RestoreDuelDisplayAnimations(void);
u16 RunLinkDuel(void);
u16 RunCharacterDuel(void);
u16 RunPoolDuel(void);
u16 RunDemoDuel(void);
u16 RunExamDuel(void);

/* RunCharacterDuel */
const StepFunc character_duel_steps[] = {
    StartCharacterDuel,
    PlayCharacterDuel,
    EndCharacterDuel,
    NULL,
};

/* RunExamDuel */
const StepFunc exam_duel_steps[] = {
    StartExamDuel,
    PlayExamDuel,
    RunDuelEndStep,
    NULL,
};

/* RunPoolDuel */
const StepFunc pool_duel_steps[] = {
    SetUpScriptedDuel,
    PlayPoolDuel,
    EndPoolDuel,
    NULL,
};

/* RunDemoDuel */
const StepFunc demo_duel_steps[] = {
    SetUpStoryDuel, PlayDemoDuel, FadeOutDuelDisplayStep, RestoreDuelDisplayAnimations, NULL,
};

const struct DuelRunner duel_runners[5] = {
    {DUEL_KIND_LINK, 1, RunLinkDuel}, {DUEL_KIND_CHARACTER, 0, RunCharacterDuel},
    {DUEL_KIND_POOL, 0, RunPoolDuel}, {DUEL_KIND_DEMO, 0, RunDemoDuel},
    {DUEL_KIND_EXAM, 0, RunExamDuel},
};
