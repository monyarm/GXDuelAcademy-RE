#include "global.h"
#include "game/steps.h"

u16 F_080E96D4(void);
u16 F_080EA36C(void);
u16 F_080EA41C(void);
u16 F_080EA444(void);

/* RunPuzzleScreen, whose last step starts another screen */
const StepFunc puzzle_steps[] = {
    F_080E96D4,
    F_080EA36C,
    F_080EA41C,
    F_080EA444,
};
