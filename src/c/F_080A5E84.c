#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A8164(void *);

void F_080A5E84(void) {
    struct Unk1DC *screen = (struct Unk1DC *)SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->unk_52C; i++) F_080A8164(screen->unk_51C[i]);
}
