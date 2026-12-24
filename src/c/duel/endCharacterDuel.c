#include "global.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void RemoveCardFromTrunk(u16 card, s32 count);
u16 WonFreeDuel(void);
u16 F_08009EB0(void);
u16 RunDuelEnd(void);

/* a step of a DuelRunner; the card staked against Titan is lost with the duel */
u16 EndCharacterDuel(void) {
    switch (SysState.duel_substep) {
        case 0:
            if (SysState.duel == DUEL_TITAN_SHADOW_DUEL) {
                switch (DUEL_FIELD->select.duel_result) {
                    case DUEL_LOST:
                        RemoveCardFromTrunk(SysState.staked_card, 1);
                        break;
                }
            }
            if (WonFreeDuel()) {
                SysState.duel_substep = 10;
                return RunDuelEnd();
            } else {
                SysState.duel_substep++;
                return F_08009EB0();
            }
        case 10:
            return RunDuelEnd();
        default:
            return F_08009EB0();
    }
}
