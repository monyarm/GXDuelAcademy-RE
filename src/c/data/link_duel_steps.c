#include "global.h"
#include "game/steps.h"

u16 F_08004A24(void);
u16 PlayLinkDuel(void);
u16 ScreenRouterDispatch(void);
u16 RunLinkError(void);

/* RunLinkDuel; the last two entries are not reached by counting up */
const StepFunc link_duel_steps[] = {
    F_08004A24, PlayLinkDuel, ScreenRouterDispatch, NULL, RunLinkError, NULL,
};
