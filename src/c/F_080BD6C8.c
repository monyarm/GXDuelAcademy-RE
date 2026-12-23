#include "global.h"
#include "structs/Unk1C8.h"
#include "structs/SysState.h"

void F_080BD6C8(s32 index) {
    struct Unk1C8 *list = SysState.unk_1C8;

    if (list) {
        list->unk_154[index] = 0;
        list->unk_17C[index] = 0;
    }
}
