#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 InitBootScreen(void);
u16 RunBootScreens(void);
u16 GoToTitleScreen(void);

const char *const yes_no_choices[] = {
    str_yes,
    str_no,
    NULL,
    NULL,
};

/* RunBoot */
const StepFunc boot_steps[] = {
    InitBootScreen,
    RunBootScreens,
    GoToTitleScreen,
    NULL,
};
