#include "global.h"
#include "game/steps.h"

u16 SetUpDebugMenu(void);
u16 LoadDebugMenu(void);
u16 RunDebugMenu(void);
u16 RunDebugDuel(void);
u16 FadeOutDebugDuel(void);
u16 InitTitleScreen(void);
u16 SetUpTitleScreenGraphics(void);
u16 ShowTitleMenu(void);
u16 FadeInTitleScreen(void);
u16 RunTitleIntro(void);
u16 RunTitleMenu(void);
u16 ShowTitleChoice(void);
u16 LeaveTitleScreen(void);
u16 ShowEraseDataWarning(void);
u16 FadeInEraseDataWarning(void);
u16 ChooseEraseData(void);
u16 FadeOutTitlePicture(void);
u16 EraseSaveData(void);
u16 StartNewGame(void);
u16 FadeOutTitleScreen(void);

/* RunDebugDuelMenu */
const StepFunc debug_duel_steps[] = {
    SetUpDebugMenu, LoadDebugMenu, RunDebugMenu, RunDebugDuel, FadeOutDebugDuel, NULL,
};

/* RunTitleScreen */
const StepFunc title_steps[] = {
    InitTitleScreen,      SetUpTitleScreenGraphics,
    ShowTitleMenu,        FadeInTitleScreen,
    RunTitleIntro,        RunTitleMenu,
    ShowTitleChoice,      LeaveTitleScreen,
    ShowEraseDataWarning, FadeInEraseDataWarning,
    ChooseEraseData,      FadeOutTitlePicture,
    EraseSaveData,        StartNewGame,
    FadeOutTitleScreen,   NULL,
};
