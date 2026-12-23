#include "global.h"
#include "game/steps.h"

u16 F_08005640(void);
u16 F_08005830(void);
u16 F_0800586C(void);
u16 F_08005CEC(void);
u16 F_08005D5C(void);
u16 F_08005D8C(void);
u16 F_08005F5C(void);
u16 F_08005FDC(void);
u16 F_08006014(void);
u16 F_080060B0(void);
u16 F_08006138(void);
u16 F_08006150(void);
u16 F_08006160(void);
u16 RunLinkDuel(void);
u16 RunCharacterDuel(void);
u16 RunPoolDuel(void);
u16 RunDemoDuel(void);
u16 RunExamDuel(void);

/* RunCharacterDuel */
const StepFunc character_duel_steps[] = {
    F_08005640,
    F_08005830,
    F_0800586C,
    NULL,
};

/* RunExamDuel */
const StepFunc exam_duel_steps[] = {
    F_08005CEC,
    F_08005D5C,
    F_08005D8C,
    NULL,
};

/* RunPoolDuel */
const StepFunc pool_duel_steps[] = {
    F_08005F5C,
    F_08005FDC,
    F_08006014,
    NULL,
};

/* RunDemoDuel */
const StepFunc demo_duel_steps[] = {
    F_080060B0, F_08006138, F_08006150, F_08006160, NULL,
};

const struct DuelRunner duel_runners[5] = {
    {1, 1, RunLinkDuel}, {2, 0, RunCharacterDuel}, {3, 0, RunPoolDuel},
    {4, 0, RunDemoDuel}, {5, 0, RunExamDuel},
};
