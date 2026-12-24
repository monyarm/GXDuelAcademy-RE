#include "global.h"

s32 F_080DD84C(u32 a0, u32 a1) {
    return a0 ^ RandomFromSeed(a1, a1);
}
