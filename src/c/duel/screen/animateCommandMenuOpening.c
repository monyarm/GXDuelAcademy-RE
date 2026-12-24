#include "global.h"
#include "game/save.h"
#include "structs/CommandMenu.h"
#include "structs/SaveData.h"

void DrawCommandMenu(void);

s32 AnimateCommandMenuOpening(void) {
    DrawCommandMenu();
    if (++CommandMenu.open_frames >= COMMAND_MENU_FRAMES) {
        CommandMenu.open_frames = COMMAND_MENU_FRAMES;
        return 1;
    }
    return 0;
}
