#include "global.h"
#include "game/link_duel.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void QueueDuelCommand(u16 command, const void *data, u32 size);

/* the other GBA is told what its player is asked */
void FlushTargetSelectRequest(void) {
    u16 data[9];

    DUEL_FIELD->select.asking = 1;
    DUEL_FIELD->select.action_step = 0;
    DUEL_FIELD->select.unused_45 = 0;
    DUEL_FIELD->select.linked = 0;
    DUEL_FIELD->select.unused_30_11 = 0;
    if (DUEL_FIELD->select.request_player && SysState.duel_linked) {
        enum TargetRequest request = DUEL_FIELD->select.request;

        if (request != REQUEST_RANDOM_DISCARD) {
            data[0] = request;
            LoadDataInWordChuncks(&data[1], DUEL_FIELD->select.request_args,
                                  sizeof(DUEL_FIELD->select.request_args));
            QueueDuelCommand(DUEL_COMMAND_TARGET_REQUEST, data, sizeof(data));
            DuelEngine.target_request_answered = 0;
            DUEL_FIELD->select.linked = 1;
        }
    }
}
