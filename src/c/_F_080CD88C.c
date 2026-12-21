#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD88C(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 35;
    else if (SaveData.rank <= 10) v = 41;
    else v = 47;
    return v;
}
