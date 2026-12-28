#include "global.h"
#include "structs/SysState.h"

s32 RunDemoDuelScript(void) {
    u16 result;
    switch (SysState.duel) {
        case 65:
            result = RunPowerBondDemoScript();
            return result;
        case 80:
            result = StateMachineDuelScreen();
            return result;
        case 129:
            result = RunCyberEndDemoScript();
            return result;
        default:
            return 1;
    }
}
