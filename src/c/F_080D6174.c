#include "global.h"
#include "structs/SaveData.h"

s32 F_080D6174(void) {
    F_080D638C();
    F_080D6E3C();
    if (F_080E25BC(SaveData.unk_0_3 + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
