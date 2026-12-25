#include "global.h"
#include "structs/SysState.h"

#define PARAMETER(name) *(u16 *)&affine->name

void SetOamScale(u16 index, u32 x, u32 y) {
    struct ObjAffine *affine = SysState.obj_affine;

    affine += index;
    PARAMETER(pa) = x;
    PARAMETER(pb) = 0;
    PARAMETER(pc) = 0;
    PARAMETER(pd) = y;
}
