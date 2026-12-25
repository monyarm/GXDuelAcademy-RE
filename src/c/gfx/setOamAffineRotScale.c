#include "global.h"
#include "structs/SysState.h"

extern const s16 sine_table[];

void SetOamAffineRotScale(u16 index, u16 scale, u16 angle) {
    struct ObjAffine *affine = SysState.obj_affine;
    s32 sin = sine_table[angle & 127];
    s32 cos = sine_table[(angle + 32) & 127];
    s32 minus_sin = sine_table[(angle + 64) & 127];

    affine += index;
    sin *= scale;
    cos *= scale;
    minus_sin *= scale;
    sin >>= 8;
    cos >>= 8;
    minus_sin >>= 8;
    affine->pa = cos;
    affine->pb = sin;
    affine->pc = minus_sin;
    affine->pd = cos;
}
