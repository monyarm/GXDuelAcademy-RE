#include "global.h"

s32 RoundToTens(u32 value) {
    return __divsi3(value + 5, 10) * 10;
}
