#include "global.h"

s32 OpenSettingsScreen(void) {
    u16 step;
    step = 0;
    LoadPdaScreen(&step, 0);
    do {
    } while (OpenPdaSettings(&step) << 16 == 0);
    return 1;
}
