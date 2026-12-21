#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD910(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 95;
    else if (SaveData.rank <= 10) v = 101;
    else v = 107;
    return v;
}
