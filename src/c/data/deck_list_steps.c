#include "global.h"
#include "game/steps.h"

u16 LoadDebugDeckMenu(void);
u16 FadeInDeckList(void);
u16 HandleDebugMenuKeys(void);
u16 FadeOutDeckList(void);
u16 CloseDeckList(void);
u16 StartDebugMenuScreen(void);

/* RunDeckList */
const StepFunc deck_list_steps[] = {
    LoadDebugDeckMenu, FadeInDeckList, HandleDebugMenuKeys,  FadeOutDeckList,
    CloseDeckList,     NULL,           StartDebugMenuScreen,
};
