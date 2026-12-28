#include "global.h"
#include "structs/SysState.h"

s32 RunDemoDuelScript(void) {
    u16 result;
    switch (SysState.duel) {
        case 65:
            result = F_08006F44();
            return result;
        case 80:
            result = StateMachineDuelScreen();
            return result;
        case 129:
            result = F_08007A08();
            return result;
        default:
            return 1;
    }
}
