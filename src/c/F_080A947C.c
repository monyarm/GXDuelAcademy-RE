#include "global.h"
#include "structs/SaveData.h"

s32 F_080A947C(void) {
    if (F_080E25BC(SAVE_OPTION_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
