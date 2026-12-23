#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"

void F_08081E50(void);
s32 F_08096E18(void);

/* starts to show a chain */
s32 ShowChain(struct CardChain *chain, u16 a1) {
    DuelState.chain = chain;
    DuelState.unk_428_4 = a1;
    F_08081E50();
    DuelState.unk_428_5 = 1;
    DuelState.unk_428_6 = 0;
    DuelState.unk_428_13 = 0;
    DuelState.unk_428_0 = 0;
    DuelState.unk_0_0 = 3;
    REG_BLDCNT = 0xCE;
    REG_BLDY = 0;
    return F_08096E18();
}
