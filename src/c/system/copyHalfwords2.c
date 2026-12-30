#include "global.h"

s32 CopyHalfwords2(s32 src, s32 dst, s32 size) {
    LoadDataInWordChuncks(dst, src, (size + 1) / 2 * 2, src);
    return (size + 1) / 2;
}
