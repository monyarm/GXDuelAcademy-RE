#include "global.h"
#include "game/title_screen.h"
#include "structs/ScreenWork.h"

void DrawTitleMenuFirstEntry(u32 position, u32 chosen);
void DrawTitleMenuSecondEntry(u32 position, u32 chosen);

/* one entry in the middle without a saved game, else two */
void DrawTitleMenu(void) {
    if (TITLE_SCREEN->has_save == 1) {
        switch (TITLE_SCREEN->choice) {
            case TITLE_NEW_GAME:
                DrawTitleMenuFirstEntry(POSITION(32, 120), 1);
                DrawTitleMenuSecondEntry(POSITION(152, 120), 0);
                break;
            case TITLE_CONTINUE:
                DrawTitleMenuFirstEntry(POSITION(32, 120), 0);
                DrawTitleMenuSecondEntry(POSITION(152, 120), 1);
                break;
        }
    } else DrawTitleMenuFirstEntry(POSITION(92, 120), 1);
}
