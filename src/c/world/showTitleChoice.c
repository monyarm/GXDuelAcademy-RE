#include "global.h"
#include "structs/ScreenWork.h"

void DrawTitleMenu(void);
void F_080E84C0(void);

/* for 60 more frames */
s32 ShowTitleChoice(void) {
    s32 done = 0;

    F_080E84C0();
    DrawTitleMenu();
    if (TITLE_SCREEN->frames > 60) done = 1;
    return done;
}
