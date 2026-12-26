#include "global.h"

struct ObjFlags
{
    u32 a:18;
    u32 x:1;
    u32 frames:2;
};
s32 F_080B7050(s32 *a0) {
    s32 v0;
    if (*a0 << 13 < 0) {
        v0 = ((u32)(*a0 << 11) >> 30) + 1;
    } else {
        v0 = 0;
    }
    return v0;
}
