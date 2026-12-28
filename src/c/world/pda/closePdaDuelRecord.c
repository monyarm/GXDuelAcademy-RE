#include "global.h"
#include "structs/PdaScreen.h"

s32 ClosePdaDuelRecord(void) {
    DrawPdaPageHeader();
    PdaScreen.substep = 0;
    return 1;
}
