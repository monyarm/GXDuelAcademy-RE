#include "global.h"
#include "structs/PdaScreen.h"

s32 ClosePdaDuelRecord(void) {
    F_080C4BDC();
    PdaScreen.substep = 0;
    return 1;
}
