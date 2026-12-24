#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 F_08000E58(void);
u16 F_080012E8(void);
u16 GoToTitleScreen(void);

const char *const yes_no_choices[] = {
    str_yes,
    str_no,
    NULL,
    NULL,
};

/* RunBoot */
const StepFunc boot_steps[] = {
    F_08000E58,
    F_080012E8,
    GoToTitleScreen,
    NULL,
};
