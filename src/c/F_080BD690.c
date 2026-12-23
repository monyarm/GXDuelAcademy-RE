#include "global.h"
#include "structs/Unk1C8.h"
#include "structs/SysState.h"

void F_080BD690(s32 index, s32 n, s32 (*value)(u16)) {
    struct Unk1C8 *list = SysState.unk_1C8;

    if (list) {
        list->unk_154[index] = value;
        list->unk_17C[index] = n + 1;
    }
}
