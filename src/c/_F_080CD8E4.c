#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD8E4(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 75;
    else if (SaveData.rank <= 10) v = 81;
    else v = 87;
    return v;
}
