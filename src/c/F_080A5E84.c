#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void FreeSprite(void *);

void F_080A5E84(void) {
    struct Unk1DC *screen = (struct Unk1DC *)SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->unk_52C; i++) FreeSprite(screen->unk_51C[i]);
}
