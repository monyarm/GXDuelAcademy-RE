#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

s32 FinishDialogue(void) {
    struct Dialogue *dialogue = SysState.dialogue;

    if (dialogue != NULL) {
        if (!dialogue->unk_198_0) dialogue->unk_198_0 = 1;
        if (dialogue->result == 0) dialogue->result = 1;
    }
    return 1;
}
