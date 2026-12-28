#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"

void InitChainBanner(void);
s32 ClearCursorInfo(void);

s32 ShowChain(struct CardChain *chain, u16 resolving) {
    DuelState.chain = chain;
    DuelState.chain_resolving = resolving;
    InitChainBanner();
    DuelState.field_covered = 1;
    DuelState.chain_line_height = 0;
    DuelState.unused_428_13 = 0;
    DuelState.chain_step = 0;
    DuelState.overlay = OVERLAY_CHAIN;
    REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
    REG_BLDY = 0;
    return ClearCursorInfo();
}
