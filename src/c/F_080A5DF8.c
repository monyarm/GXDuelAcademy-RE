#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void F_080A5DF8(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->unk_52C; i++) screen->unk_51C[i]->flags &= ~0x300;
}
