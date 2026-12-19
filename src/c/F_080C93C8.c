#include "global.h"
#include "structs/SaveData.h"

s32 F_080C93C8(void) {
    s32 v0;
    if (F_080E25BC(SaveData.unk_0_3 + 1) == 0) {
        F_080C9B28();
        v0 = 0;
    } else {
        v0 = 1;
    }
    return v0;
}
