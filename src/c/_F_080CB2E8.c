#include "global.h"
#include "structs/SaveData.h"

s32 F_080CB2E8(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 50;
    else if (SaveData.rank <= 10) v = 56;
    else v = 62;
    return v;
}
