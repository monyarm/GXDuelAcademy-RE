#include "global.h"
#include "structs/ScreenWork.h"

void DrawTitleMenu(void);
void UpdateTitleScreen(void);

/* for 60 more frames */
s32 ShowTitleChoice(void) {
    s32 done = 0;

    UpdateTitleScreen();
    DrawTitleMenu();
    if (TITLE_SCREEN->frames > 60) done = 1;
    return done;
}
