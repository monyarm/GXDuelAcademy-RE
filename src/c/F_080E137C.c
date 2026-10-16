#include "global.h"

extern u32 TextState;

u32 F_080E137C(u32 a0) {
    TextState = a0;
    return a0;
}
