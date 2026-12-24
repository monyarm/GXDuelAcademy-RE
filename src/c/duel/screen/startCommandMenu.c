#include "global.h"
#include "structs/DuelState.h"

void StartCommandMenu(void) {
    if (DuelState.command_menu_step == 0) DuelState.command_menu_step = 1;
}
