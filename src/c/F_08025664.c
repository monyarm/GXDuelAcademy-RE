#include "global.h"
#include "structs/Duelist.h"

u32 F_08025664(u32 a0) {
    Duelist[0].timer = a0;
    Duelist[1].timer = a0;
    return a0;
}
