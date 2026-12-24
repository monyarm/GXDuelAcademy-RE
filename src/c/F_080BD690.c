#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void F_080BD690(s32 index, s32 n, s32 (*value)(u16)) {
    struct Dialogue *list = SysState.dialogue;

    if (list) {
        list->unk_154[index] = value;
        list->unk_17C[index] = n + 1;
    }
}
