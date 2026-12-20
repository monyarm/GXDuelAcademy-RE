#include "global.h"

void F_0801ABD0(u32 a0, u32 a1) {
    s32 v0;
    if (a1 != 0) {
        v0 = 43;
        if (a0 != 0) v0 = 32811;
        QueueActionParam(v0, (u16)a1, v0);
    }
}
