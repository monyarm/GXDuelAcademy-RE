#include "global.h"
#include "structs/DuelEngine.h"

u16 GetDuelOptionResult(u16 command) {
    if (IS_DUEL_OPTION(command)) {
        u32 option = command - DUEL_OPTION_COMMAND;
        return DuelEngine.option_results[option];
    }
    return 0xFFFF;
}
