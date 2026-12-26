#include "global.h"
#include "game/steps.h"

u16 InitLanguageSelect(void);
u16 StartLanguageSelect(void);
u16 F_080E71D4(void);
u16 FadeOutDebugMenu(void);

/* RunLanguageSelect */
const StepFunc language_select_steps[] = {
    InitLanguageSelect, StartLanguageSelect, F_080E71D4, FadeOutDebugMenu, NULL,
};
