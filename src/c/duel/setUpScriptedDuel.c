#include "global.h"
#include "structs/SysState.h"
u16 FadeInDuelDisplay(void);
void ClearDuel(void);
void InitDuelState(void);
void SetUpTimedDuel(u16 duel);

/* a step of a DuelRunner */
u16 SetUpScriptedDuel(void) {
    switch (SysState.duel_substep) {
        case 0:
            ClearDuel();
            SetUpTimedDuel(SysState.duel);
            InitDuelState();
            SysState.vblank_timer_on = 0;
            SysState.vblank_timer = 0;
            SysState.duel_substep++;
            return 0;
        default:
            return FadeInDuelDisplay();
    }
}
