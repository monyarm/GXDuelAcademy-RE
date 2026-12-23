#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A550C(void) {
    struct Unk1DC *screen = (struct Unk1DC *)SysState.unk_1DC;
    u32 i;

    for (i = 0; i < 3; i++) screen->unk_530[i]->flags |= 0x200;
}
