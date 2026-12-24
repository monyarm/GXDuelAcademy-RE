#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

void F_080BD6C8(s32 index) {
    struct Dialogue *list = SysState.dialogue;

    if (list) {
        list->unk_154[index] = 0;
        list->unk_17C[index] = 0;
    }
}
