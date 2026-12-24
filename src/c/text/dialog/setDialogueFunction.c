#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void SetDialogueFunction(s32 index, s32 n, s32 (*value)(u16)) {
    struct Dialogue *list = SysState.dialogue;

    if (list) {
        list->functions[index] = value;
        list->function_args[index] = n + 1;
    }
}
