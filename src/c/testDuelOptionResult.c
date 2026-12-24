#include "global.h"
#include "structs/DuelEngine.h"

u32 TestDuelOptionResult(u16 command) {
    if (IS_DUEL_OPTION(command)) {
        u32 option = command - DUEL_OPTION_COMMAND;
        return (DuelEngine.options_set & MASK_BIT(option)) != 0;
    }
    return 0;
}
