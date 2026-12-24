#include "global.h"
#include "structs/SpecialWin.h"

void ResetFinalCountdownTurn(void) {
    SpecialWinScreen.step = 0;
    SpecialWinScreen.substep = 0;
}
