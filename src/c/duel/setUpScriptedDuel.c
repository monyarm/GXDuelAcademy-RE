#include "global.h"
#include "structs/SysState.h"
u16 F_08009E90(void);
void ClearDuel(void);
void InitDuelState(void);
void F_0807A0AC(u16 duel);

/* a step of a DuelRunner */
u16 SetUpScriptedDuel(void) {
    switch (SysState.duel_substep) {
        case 0:
            ClearDuel();
            F_0807A0AC(SysState.duel);
            InitDuelState();
            SysState.vblank_timer_on = 0;
            SysState.vblank_timer = 0;
            SysState.duel_substep++;
            return 0;
        default:
            return F_08009E90();
    }
}
