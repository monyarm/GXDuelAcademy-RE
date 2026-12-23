#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A8164(void *);

s32 F_080A5880(void) {
    struct Unk1DC *screen = (struct Unk1DC *)SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->unk_52C; i++) F_080A8164(screen->unk_51C[i]);
    return 1;
}
