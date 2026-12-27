#include "global.h"
#include "game/room.h"

void CloseMessageWindow(void) {
    DrawDialogueWindow();
    DrawMessageWindow(FULL_WINDOW, 1);
}
