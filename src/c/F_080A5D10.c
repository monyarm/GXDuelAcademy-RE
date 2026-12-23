#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A8164(void *);

void F_080A5D10(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;

    for (i = 0; i < 7; i++) F_080A8164(screen->unk_500[i]);
    screen->unk_544_3 = 0;
    screen->unk_544_4 = 0;
}
