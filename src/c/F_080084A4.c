#include "global.h"
#include "structs/DuelState.h"

s32 F_080084A4(void) {
    if ((u32)(*(u8 *)&DuelState << 28) >> 28 == 3) {
        return 1;
    } else {
        return 0;
    }
}
