#include "global.h"
#include "structs/DuelEngine.h"

void ClearDuelOptionResult(u16 command) {
    u32 option;

    if ((u16)(command - 0xEC00) > 19) return;
    option = command - 0xEC00;
    DuelEngine.options_set &= ~MASK_BIT(option);
}
