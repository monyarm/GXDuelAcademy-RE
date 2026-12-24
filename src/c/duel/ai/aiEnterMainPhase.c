#include "global.h"
#include "game/duel.h"
#include "structs/AiWork.h"

s32 AiEnterMainPhase(void) {
    FastClearMemory(&AiWork, sizeof(AiWork));
    QueueAction(PLAYER_ACTION(1, ACTION_ENTER_MAIN_PHASE_1));
    return 1;
}
