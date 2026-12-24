#include "global.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"

/* the time of the one whose turn it is not */
s32 IsOtherDuelistsTimeRunning(void) {
    if (MonsterRecord.unk_5E_0) {
        if (MonsterRecord.unk_5E_1 && MonsterRecord.player) return 1;
        if (MonsterRecord.player != DUEL_FIELD->select.turn_player) return 1;
        return 0;
    }
    if (DUEL_FIELD->select.unk_30_9) {
        if (DUEL_FIELD->select.request_player != DUEL_FIELD->select.turn_player) return 1;
        return 0;
    }
    switch (EffectContext.respond_step) {
        case 11:
        case 12:
        case 111:
        case 112:
            return 1;
        case 3:
        case 4:
        case 5:
        case 6:
        case 103:
        case 104:
        case 105:
        case 106:
            if (!SysState.duel_linked) return DUEL_FIELD->select.turn_player;
            break;
    }
    switch (EffectContext.unk_7BC_26) {
        case 11:
        case 21:
            return 1;
    }
    switch (EffectContext.resolve_step) {
        case 7:
            return 1;
    }
    return 0;
}
