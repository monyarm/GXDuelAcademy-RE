#include "global.h"
#include "structs/SaveData.h"

s32 F_080CD860(void) {
    s32 v;
    if (SaveData.rank <= 2) v = 15;
    else if (SaveData.rank <= 10) v = 21;
    else v = 27;
    return v;
}
