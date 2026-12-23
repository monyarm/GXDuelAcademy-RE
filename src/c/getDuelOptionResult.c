#include "global.h"
#include "structs/DuelEngine.h"

u16 GetDuelOptionResult(u16 command) {
    if ((u16)(command - 0xEC00) <= 19) {
        u32 option = command - 0xEC00;
        return DuelEngine.option_results[option];
    }
    return 0xFFFF;
}
