#include "global.h"
#include "game/title_screen.h"
#include "structs/ScreenWork.h"

void CallsFastClearMemory(void *dst, u32 size);
u16 IsSaveHeadValid(void);

/* starts the title screen; the menu's first choice is to go on with the saved game if there is one */
s32 InitTitleScreen(void) {
    CallsFastClearMemory(TITLE_SCREEN, sizeof(struct TitleScreen));
    TITLE_SCREEN->has_save = IsSaveHeadValid();
    TITLE_SCREEN->choice = TITLE_SCREEN->has_save == 1 ? TITLE_CONTINUE : TITLE_NEW_GAME;
    return 1;
}
