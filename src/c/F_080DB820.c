#include "global.h"
#include "game/steps.h"
#include "structs/EndingScreen.h"

void F_080DB820(void) {
    FastClearMemory(&EndingScreen, sizeof(EndingScreen));
}
