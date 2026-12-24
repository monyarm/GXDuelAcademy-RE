#include "global.h"
#include "game/steps.h"

u16 LoadDebugDeckMenu(void);
u16 F_080B7F24(void);
u16 HandleDebugMenuKeys(void);
u16 F_080B80F8(void);
u16 F_080B811C(void);
u16 F_080B8150(void);

/* F_080B81BC */
const StepFunc deck_list_steps[] = {
    LoadDebugDeckMenu, F_080B7F24, HandleDebugMenuKeys, F_080B80F8, F_080B811C, NULL, F_080B8150,
};
