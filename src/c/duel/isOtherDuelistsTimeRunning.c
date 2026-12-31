#include "global.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"

/* the time of the one whose turn it is not */
s32 IsOtherDuelistsTimeRunning(void) {
    if (MonsterRecord.active) {
        if (MonsterRecord.from_link && MonsterRecord.player) return 1;
        if (MonsterRecord.player != DUEL_FIELD->select.turn_player) return 1;
        return 0;
    }
    if (DUEL_FIELD->select.asking) {
        if (DUEL_FIELD->select.request_player != DUEL_FIELD->select.turn_player) return 1;
        return 0;
    }
    switch (EffectContext.respond_step) {
        case RESPONSE_SEND:
        case RESPONSE_WAIT:
        case SECOND_RESPONSE(RESPONSE_SEND):
        case SECOND_RESPONSE(RESPONSE_WAIT):
            return 1;
        case RESPONSE_ANSWER:
        case RESPONSE_CHOOSE_CARD:
        case RESPONSE_RUN_COMMAND:
        case RESPONSE_OVER:
        case SECOND_RESPONSE(RESPONSE_ANSWER):
        case SECOND_RESPONSE(RESPONSE_CHOOSE_CARD):
        case SECOND_RESPONSE(RESPONSE_RUN_COMMAND):
        case SECOND_RESPONSE(RESPONSE_OVER):
            if (!SysState.duel_linked) return DUEL_FIELD->select.turn_player;
            break;
    }
    switch (EffectContext.activation_step) {
        case ACTIVATION_WAIT_FOR_COST:
        case ACTIVATION_WAIT_FOR_TARGETS:
            return 1;
    }
    switch (EffectContext.resolve_step) {
        case RESOLVE_WAIT_FOR_HANDLER:
            return 1;
    }
    return 0;
}
