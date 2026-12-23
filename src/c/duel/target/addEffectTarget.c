#include "global.h"

struct S
{
    u8 pad[8];
    u8 lo:4;
    u8 hi:4;
    u8 data[32];
};
void AddEffectTarget(u8 *a0, u8 a1) {
    struct S *p = (struct S *)a0;
    if (p == 0) return;
    p->data[p->lo] = a1;
    p->lo = p->lo + 1;
}
