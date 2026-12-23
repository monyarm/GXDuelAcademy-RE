#include "global.h"
#include "game/steps.h"

u16 F_080B056C(void);
u16 F_080BB4F4(void);
u16 F_080B06CC(void);
u16 F_080B06F4(void);

/* F_080BB568, F_080BB5C8 */
const StepFunc deck_edit_steps[] = {
    F_080B056C, F_080BB4F4, F_080B06CC, F_080B06F4, NULL,
};
