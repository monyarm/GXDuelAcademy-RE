#include "global.h"

struct S
{
    u32 a:4;
    u32 b:8;
    u32 c:8;
    u32 d:12;
};
extern struct S UnkRam_0202B4D0;
void F_08084440(void) {
    UnkRam_0202B4D0.b = 0;
    UnkRam_0202B4D0.c = 0;
}
