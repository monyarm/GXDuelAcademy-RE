#include "global.h"
#include "structs/SaveData.h"

s32 F_080E95A4(void) {
    s32 i;
    for (i = 0; i <= 49; i++) {
        u8 v = SaveData.unk_5B20[i * 4 + 0x4B4];
        if ((s32)(v << 30) >= 0) return 0;
    }
    return 1;
}
