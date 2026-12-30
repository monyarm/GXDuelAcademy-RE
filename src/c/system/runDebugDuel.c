#include "global.h"
#include "structs/DebugMenu.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u32 StartDuel(enum DuelKind kind, u32 duel);
s32 FindTimedDuel(u32 duel_number);

/* plays the duel chosen in the debug menu, then goes back to the menu */
s32 RunDebugDuel(void) {
    switch (SysState.step_3) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
                REG_DISPCNT = 0;
                SysState.step_3++;
            }
            return 0;
        case 1:
            switch (DebugMenu.row) {
                case DEBUG_ROW_CPU_DUEL:
                    StartDuel(DebugMenu.row, DebugMenu.values[DebugMenu.row]);
                    SysState.duel_opponent = DebugMenu.duelist;
                    break;
                case DEBUG_ROW_DUEL_PUZZLE:
                    StartDuel(DebugMenu.row, FindTimedDuel(DebugMenu.values[DebugMenu.row]));
                    break;
                default:
                    StartDuel(DebugMenu.row, DebugMenu.values[DebugMenu.row]);
                    break;
            }
            SysState.step_3++;
            return 0;
        case 2:
            if (SysState.run_duel != NULL) {
                if (SysState.run_duel()) SysState.step_3++;
            } else SysState.step_3 = 3;
            return 0;
        default:
            SysState.step_2 = 0;
            SysState.step_3 = 1;
            return 0;
    }
}
