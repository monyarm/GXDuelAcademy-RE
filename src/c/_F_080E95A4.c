#include "global.h"
#include "structs/SaveData.h"

s32 F_080E95A4(void) {
    s32 i;
    for (i = 0; i <= 49; i++) {
        if (!SaveData.unk_5FD4[i].won) return 0;
    }
    return 1;
}
