#include "global.h"

extern s32 blue_box_set[];
void F_08004548(u16 *a0, u16 a1) {
    s32 *p = &blue_box_set[1];
    LoadDataInWordChuncks(a0, p[a1], 32);
    a0[2] = F_080E1388(5, 0);
    a0[4] = F_080E1388(1, 0);
}
