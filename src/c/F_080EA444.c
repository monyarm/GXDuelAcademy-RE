#include "global.h"
#include "game/screen.h"

void F_080E6E10(void);

s32 F_080EA444(void) {
    STOP_SCREEN();
    F_080E6E10();
    return 1;
}
