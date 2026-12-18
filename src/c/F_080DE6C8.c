#include "global.h"
#include "structs/TextState.h"

s32 F_080DE6C8(void) {
    u8 *p = (u8 *)&TextState;
    s32 v = p[8];
    return (v & 2) + 10;
}
