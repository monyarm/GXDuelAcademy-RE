#include "global.h"
#include "structs/SaveData.h"

u32 F_080CB5F4(void) {
    u32 r = 0;
    u32 v = SaveData.rank;
    if (v <= 2) {
        r = 0xEB;
    }
    return r;
}
