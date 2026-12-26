#include "global.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/DemoDuel.h"

s32 StartDemoDuelScript(void) {
    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            switch (SysState.duel) {
                case POWER_BOND_DUEL:
                case CYBER_END_DUEL:
                    DuelState.list_step = 0;
                    DuelState.overlay = OVERLAY_LATER;
                    DUEL_FIELD->select.phase_state++;
                    return 0;
                case SCRIPTED_DUEL:
                    SetUpCyberEndDemo2();
                    break;
            }
    }
    DemoDuel.show_cut_ins = SAVE_SHOW_CUT_INS;
    SAVE_SHOW_CUT_INS = 1;
    return 1;
}
