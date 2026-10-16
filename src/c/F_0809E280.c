#include "global.h"

extern s32 table_17D6FAC[];

s32 F_0809E280(u32 a0, u32 a1) {
    return (u16)CallFunctionBxR2(a1, a1, table_17D6FAC[a0]);
}
