#include "global.h"
#include "structs/PdaScreen.h"

s32 F_080C6BC0(void) {
    F_080C4BDC();
    PdaScreen.substep = 0;
    return 1;
}
