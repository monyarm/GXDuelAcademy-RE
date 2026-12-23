#include "global.h"
#include "game/duel.h"

extern u32 UnkRam_0201A550;

s32 F_080734F8(void) {
    FastClearMemory(&UnkRam_0201A550, 22448);
    QueueAction(PLAYER_ACTION(1, ACTION_ENTER_MAIN_PHASE_1));
    return 1;
}
