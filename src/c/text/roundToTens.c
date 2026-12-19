#include "global.h"

s32 RoundToTens(u32 a0) {
    return __divsi3(a0 + 5, 10) * 10;
}
