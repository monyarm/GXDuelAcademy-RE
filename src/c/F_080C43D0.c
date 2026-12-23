#include "global.h"

s32 F_080C43D0(void) {
    u16 sp0;
    sp0 = 0;
    LoadPdaScreen(&sp0, 0);
    do {
    } while (OpenPdaRecordMenu(&sp0) << 16 == 0);
    return 1;
}
