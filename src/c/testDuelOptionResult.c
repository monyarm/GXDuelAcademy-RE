#include "global.h"
#include "structs/DuelEngine.h"

u32 TestDuelOptionResult(u16 command) {
    if ((u16)(command - 0xEC00) <= 19) {
        u32 option = command - 0xEC00;
        return (DuelEngine.options_set & MASK_BIT(option)) != 0;
    }
    return 0;
}
