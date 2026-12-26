#include "global.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

s32 IsDialogueTalking(void) {
    if (SysState.dialogue == NULL) return 0;
    return SysState.dialogue->talking != 0;
}
