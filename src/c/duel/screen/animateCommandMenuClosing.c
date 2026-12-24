#include "global.h"
#include "game/save.h"
#include "structs/CommandMenu.h"
#include "structs/DuelFieldState.h"
#include "structs/SaveData.h"

void DrawCommandMenu(void);

/* the chosen command stays for a moment */
s32 AnimateCommandMenuClosing(void) {
    switch (CommandMenu.closing_step) {
        case 0:
            DrawCommandMenu();
            if (++CommandMenu.wait > 32 / (SAVE_ANIMATION_SPEED + 1)) CommandMenu.closing_step++;
            return 0;
        case 1:
            DrawCommandMenu();
            if (CommandMenu.open_frames != 0) {
                if (--CommandMenu.open_frames == 0) {
                    CommandMenu.closing_step++;
                    DuelFieldState.flags &= ~FIELD_MARKS_HIDDEN;
                }
            } else {
                CommandMenu.closing_step++;
                DuelFieldState.flags &= ~FIELD_MARKS_HIDDEN;
            }
            return 0;
    }
    return 1;
}
