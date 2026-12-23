#include "global.h"
#include "structs/SysState.h"

/* scale: 0x100 / the zoom, in both directions */
void SetObjScale(u16 index, u16 scale) {
    struct ObjAffine *affine = SysState.obj_affine;

    affine += index;
    do {
        affine->pa = scale;
    } while (0); /* keeps this store before the zeros */
    affine->pb = 0;
    affine->pc = 0;
    affine->pd = scale;
}
