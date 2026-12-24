#include "global.h"
#include "game/steps.h"

u16 SetUpDebugMenu(void);
u16 LoadDebugMenu(void);
u16 F_080E7A70(void);
u16 RunDebugDuel(void);
u16 F_080E8334(void);
u16 InitTitleScreen(void);
u16 F_080E8C70(void);
u16 ShowTitleMenu(void);
u16 FadeInTitleScreen(void);
u16 F_080E8E2C(void);
u16 F_080E8FD4(void);
u16 ShowTitleChoice(void);
u16 LeaveTitleScreen(void);
u16 F_080E92D4(void);
u16 F_080E9370(void);
u16 F_080E938C(void);
u16 FadeOutTitlePicture(void);
u16 F_080E9438(void);
u16 F_080E945C(void);
u16 F_080E94AC(void);

/* RunDebugDuelMenu */
const StepFunc debug_duel_steps[] = {
    SetUpDebugMenu, LoadDebugMenu, F_080E7A70, RunDebugDuel, F_080E8334, NULL,
};

/* RunTitleScreen */
const StepFunc title_steps[] = {
    InitTitleScreen, F_080E8C70, ShowTitleMenu,   FadeInTitleScreen,
    F_080E8E2C,      F_080E8FD4, ShowTitleChoice, LeaveTitleScreen,
    F_080E92D4,      F_080E9370, F_080E938C,      FadeOutTitlePicture,
    F_080E9438,      F_080E945C, F_080E94AC,      NULL,
};
