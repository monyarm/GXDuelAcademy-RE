#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD968(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 135;
    else if (SaveData.rank <= 10) v = 141;
    else v = 147;
    return v;
}
