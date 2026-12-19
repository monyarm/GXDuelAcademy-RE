#include "global.h"

struct Ent
{
    u8 pad[8];
    u16 lo:12;
    u16 hi:4;
};

void F_080A8360(struct Ent **arg0, u32 arg1, s32 arg2) {
    struct Ent *p;
    u32 off;
    u32 i;
    off = (*arg0)->lo;
    i = 0;
    while (i < arg1) {
        p = *arg0++;
        p->lo = p->lo + arg2 - off;
        i++;
    }
}

void F_080A8310(u32 *arg0, u32 arg1, u32 arg2);
