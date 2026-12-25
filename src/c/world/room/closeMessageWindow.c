#include "global.h"
#include "game/room.h"

void CloseMessageWindow(void) {
    F_080BD478();
    DrawMessageWindow(FULL_WINDOW, 1);
}
