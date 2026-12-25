#include "global.h"
#include "structs/SysState.h"

void SetOamRotation(u16 index, u16 cos, s16 sin) {
    struct ObjAffine *affine = SysState.obj_affine;

    affine += index;
    affine->pa = cos;
    affine->pb = sin;
    affine->pc = -(s16)sin;
    affine->pd = cos;
}
