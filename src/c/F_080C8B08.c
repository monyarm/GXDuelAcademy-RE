#include "global.h"
#include "structs/SaveData.h"

s32 F_080C8B08(void) {
    F_080C9B28();
    if (F_080E2634(SaveData.unk_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
