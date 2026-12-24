#include "global.h"
#include "game/steps.h"

u16 SetUpDebugMenu(void);
u16 LoadDebugMenu(void);
u16 F_080E7A70(void);
u16 RunDebugDuel(void);
u16 F_080E8334(void);
u16 F_080E8C44(void);
u16 F_080E8C70(void);
u16 ShowTitleMenu(void);
u16 F_080E8DEC(void);
u16 F_080E8E2C(void);
u16 F_080E8FD4(void);
u16 F_080E920C(void);
u16 F_080E9230(void);
u16 F_080E92D4(void);
u16 F_080E9370(void);
u16 F_080E938C(void);
u16 F_080E93D8(void);
u16 F_080E9438(void);
u16 F_080E945C(void);
u16 F_080E94AC(void);

/* RunDebugDuelMenu */
const StepFunc debug_duel_steps[] = {
    SetUpDebugMenu, LoadDebugMenu, F_080E7A70, RunDebugDuel, F_080E8334, NULL,
};

/* RunTitleScreen */
const StepFunc title_steps[] = {
    F_080E8C44, F_080E8C70, ShowTitleMenu, F_080E8DEC, F_080E8E2C, F_080E8FD4, F_080E920C, F_080E9230,
    F_080E92D4, F_080E9370, F_080E938C,    F_080E93D8, F_080E9438, F_080E945C, F_080E94AC, NULL,
};
