#include "global.h"
#include "game/steps.h"

u16 SetUpLinkDuel(void);
u16 PlayLinkDuel(void);
u16 ScreenRouterDispatch(void);
u16 RunLinkError(void);

/* RunLinkDuel; the last two entries are not reached by counting up */
const StepFunc link_duel_steps[] = {
    SetUpLinkDuel, PlayLinkDuel, ScreenRouterDispatch, NULL, RunLinkError, NULL,
};
