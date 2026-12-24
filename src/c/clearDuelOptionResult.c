#include "global.h"
#include "structs/DuelEngine.h"

void ClearDuelOptionResult(u16 command) {
    u32 option;

    if (!IS_DUEL_OPTION(command)) return;
    option = command - DUEL_OPTION_COMMAND;
    DuelEngine.options_set &= ~MASK_BIT(option);
}
