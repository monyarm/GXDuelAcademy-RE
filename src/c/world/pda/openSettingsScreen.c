#include "global.h"

s32 OpenSettingsScreen(void) {
    u16 sp0;
    sp0 = 0;
    LoadPdaScreen(&sp0, 0);
    do {
    } while (OpenPdaSettings(&sp0) << 16 == 0);
    return 1;
}
