#include "global.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

s32 WonFreeDuel(void) {
    switch (SysState.duel) {
        case 0 ... 27:
        case DUEL_FONTAINE_DROPOUT:
            switch (DUEL_FIELD->select.duel_result) {
                case DUEL_WON:
                    return 1;
            }
    }
    return 0;
}
