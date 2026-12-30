#include "global.h"
#include "duels.h"
#include "structs/SysState.h"

s32 RunDemoDuelScript(void) {
    u16 result;
    switch (SysState.duel) {
        case DUEL_SYRUS_POWER_BOND:
            result = RunPowerBondDemoScript();
            return result;
        case DUEL_BEAUREGARD_GOBLIN_KING:
            result = RunGoblinDemoScript();
            return result;
        case DUEL_ZANE_VS_DIMITRI_AUTO:
            result = RunCyberEndDemoScript();
            return result;
        default:
            return 1;
    }
}
