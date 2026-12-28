#include "global.h"
#include "structs/DuelState.h"
#include "structs/ScriptedDuel.h"

s32 RunActionQueue(void);
s32 RefreshCardStatsWhenDue(void);
u16 RunMessageOverDuel(void);
s32 ProcessTargetSelectRequest(void);
s32 RunMonsterRecord(void);
s32 RunPendingEffects(void);
s32 RunScriptedDuelCommand(void);
void QueueActionParam(u32 action, u32 param);

/* 1 a second after the script's end */
s32 RunScriptedDuel(void) {
    if (DuelState.screen_running) return 0;
    if (DuelState.overlay) return 0;
    if (RunActionQueue()) return 0;
    if (!RefreshCardStatsWhenDue()) return 0;
    if (RunMessageOverDuel()) return 0;
    if (ProcessTargetSelectRequest()) return 0;
    if (RunMonsterRecord()) return 0;
    if (RunPendingEffects()) return 0;
    switch (ScriptedDuel.step) {
        case 0:
            QueueActionParam(28, 0);
            ScriptedDuel.step++;
            break;
        case 1:
            if (!RunScriptedDuelCommand()) ScriptedDuel.step++;
            break;
        case 2:
            ScriptedDuel.frames++;
            if (ScriptedDuel.frames >= 60) return 1;
            break;
    }
    return 0;
}
