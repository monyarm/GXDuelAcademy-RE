#include "global.h"
#include "structs/TextState.h"

s32 GetSjisGlyphWidth(void) {
    u8 *p = (u8 *)&TextState;
    s32 v = p[8];
    return (v & 2) + 10;
}
