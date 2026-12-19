#include "global.h"
#include "structs/SaveData.h"

s32 F_080B06CC(void) {
    F_080B9598();
    if (F_080E25BC(SaveData.unk_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
