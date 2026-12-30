#include "global.h"
#include "structs/SysState.h"

extern const s16 sine_table[];

/* the matrix of an OBJ turned by the low 7 bits of `angle`; its high 4 bits are the size: 0 to 7 make it 1 to 8 times
   as big, 9 to 15 1 to 7 times smaller (nothing calls it) */
void SetOamMatrixPacked(u16 index, u16 angle) {
    struct ObjAffine *affine = SysState.obj_affine;
    s16 sine, cosine, minus_sine;
    s16 size;

    sine = sine_table[angle & 127];
    cosine = sine_table[(angle + 32) & 127];
    minus_sine = sine_table[(angle + 64) & 127];
    affine += index;
    size = (angle & 0xF000) >> 12;
    if (size < 8) {
        sine /= size + 1;
        cosine /= size + 1;
        minus_sine /= size + 1;
    } else {
        sine *= size - 8;
        cosine *= size - 8;
        minus_sine *= size - 8;
    }
    affine->pa = cosine;
    affine->pb = sine;
    affine->pc = minus_sine;
    affine->pd = cosine;
}
