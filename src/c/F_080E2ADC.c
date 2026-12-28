#include "global.h"

s32 F_080E2ADC(s32 src, s32 dst, s32 size) {
    LoadDataInWordChuncks(dst, src, (size + 1) / 2 * 2, src);
    return (size + 1) / 2;
}
