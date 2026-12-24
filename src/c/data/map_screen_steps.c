#include "global.h"
#include "game/steps.h"

u16 InitMapScreen(void);
u16 OpenIslandMap(void);
u16 F_080ED5F4(void);
u16 F_080ED61C(void);
u16 F_080ED890(void);
u16 F_080EE254(void);
u16 F_080EE534(void);
u16 LeaveMapForPda(void);
u16 LeaveMapForShop(void);
u16 LeaveMapForEnding(void);
u16 F_080EE7D4(void);
u16 LeaveMapScreen(void);

/* RunMapScreen */
const StepFunc map_screen_steps[] = {
    InitMapScreen, OpenIslandMap,  F_080ED5F4,      F_080ED61C,        F_080ED890, F_080EE254,
    F_080EE534,    LeaveMapForPda, LeaveMapForShop, LeaveMapForEnding, F_080EE7D4, LeaveMapScreen,
};
