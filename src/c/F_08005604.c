#include "global.h"
#include "duels.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

s32 F_08005604(void) {
    switch (SysState.duel) {
        case 0 ... 27:
        case DUEL_FONTAINE_DROPOUT:
            switch (DUEL_FIELD->select.unk_1F_5) {
                case 1:
                    return 1;
            }
    }
    return 0;
}
