#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A44A0(void) {
    struct Unk1DC *screen = SysState.unk_1DC;

    screen->unk_4C4 = 10;
    screen->unk_4C6 = 10;
    REG_MOSAIC = 0;
    REG_BG2CNT |= BGCNT_MOSAIC;
    screen->unk_544_2 = 1;
    screen->unk_53E = 0;
}
