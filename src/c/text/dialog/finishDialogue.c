#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

s32 FinishDialogue(void) {
    struct Dialogue *dialogue = SysState.dialogue;

    if (dialogue != NULL) {
        if (!dialogue->step_started) dialogue->step_started = 1;
        if (dialogue->result == 0) dialogue->result = 1;
    }
    return 1;
}
