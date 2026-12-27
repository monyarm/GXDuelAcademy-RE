#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"

void DrawChainLines(void);
s32 FadeOutChainBanner(void);

s32 FadeOutChainLines(void) {
    DrawChainLines();
    return (u16)FadeOutChainBanner();
}

s32 UncoverFieldAfterChain(void) {
    DuelState.field_covered = 0;
    DuelFieldState.flags &= ~FIELD_COVERED;
    return 1;
}
