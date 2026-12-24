#include "global.h"
#include "game/steps.h"
#include "structs/EndingScreen.h"

void ClearEndingScreen(void) {
    FastClearMemory(&EndingScreen, sizeof(EndingScreen));
}
