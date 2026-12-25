#include "global.h"
#include "structs/SysState.h"

/* two parameters in each word, the first in its high half */
void SetOamMatrix(u16 index, u32 pa_pb, u32 pc_pd) {
    struct ObjAffine *affine = SysState.obj_affine;

    affine += index;
    affine->pa = pa_pb >> 16;
    affine->pb = pa_pb;
    affine->pc = pc_pd >> 16;
    affine->pd = pc_pd;
}
