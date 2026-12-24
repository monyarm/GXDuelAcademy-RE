#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void ClearDialogueFunction(s32 index) {
    struct Dialogue *list = SysState.dialogue;

    if (list) {
        list->functions[index] = 0;
        list->function_args[index] = 0;
    }
}
