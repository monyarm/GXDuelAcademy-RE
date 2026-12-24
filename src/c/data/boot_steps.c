#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 F_080F223C(void);
u16 ReadSram(void);
u16 F_080F2304(void);
u16 VerifySram(void);
u16 F_08000E58(void);
u16 F_080012E8(void);
u16 GoToTitleScreen(void);

/* the save library; no direct reference */
const StepFunc sram_functions[] = {
    F_080F223C,
    ReadSram,
    F_080F2304,
    VerifySram,
};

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
