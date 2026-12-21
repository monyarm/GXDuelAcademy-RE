#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD8B8(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 55;
    else if (SaveData.rank <= 10) v = 61;
    else v = 67;
    return v;
}
