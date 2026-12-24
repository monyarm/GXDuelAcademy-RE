#include "global.h"
#include "structs/SysState.h"

s32 RunDemoDuelScript(void) {
    u16 v0;
    switch (SysState.duel) {
        case 65:
            v0 = F_08006F44();
            return v0;
        case 80:
            v0 = StateMachineDuelScreen();
            return v0;
        case 129:
            v0 = F_08007A08();
            return v0;
        default:
            return 1;
    }
}
