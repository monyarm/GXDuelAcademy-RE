#include "global.h"
#include "structs/SaveData.h"

s32 F_080D8280(void) {
    if (F_080E25BC(SaveData.unk_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
