#include "global.h"

s32 F_080E2AFC(s32 a0, s32 a1, s32 a2) {
    LoadDataInWordChuncks(a1, a0, (a2 + 1) / 2 << 1, a0);
    return (a2 + 1) / 2;
}
