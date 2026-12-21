#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD93C(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 115;
    else if (SaveData.rank <= 10) v = 121;
    else v = 127;
    return v;
}
