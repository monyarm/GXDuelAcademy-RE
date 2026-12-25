#include "global.h"
#include "game/steps.h"

u16 InitMapScreen(void);
u16 OpenIslandMap(void);
u16 FadeInMapScreen(void);
u16 ChooseMapArea(void);
u16 RunMapMenu(void);
u16 EnterMapPlace(void);
u16 CloseMapMenu(void);
u16 LeaveMapForPda(void);
u16 LeaveMapForShop(void);
u16 LeaveMapForEnding(void);
u16 RunMapNewMail(void);
u16 LeaveMapScreen(void);

/* RunMapScreen */
const StepFunc map_screen_steps[] = {
    InitMapScreen, OpenIslandMap,  FadeInMapScreen, ChooseMapArea,     RunMapMenu,    EnterMapPlace,
    CloseMapMenu,  LeaveMapForPda, LeaveMapForShop, LeaveMapForEnding, RunMapNewMail, LeaveMapScreen,
};
