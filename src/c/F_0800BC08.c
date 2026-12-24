#include "global.h"

s32 F_0800BC08(void) {
    s32 v0;
    if (FadeOutPdaDuelRecord() == 0) {
        v0 = 0;
    } else {
        ClosePdaDuelRecord();
        v0 = 1;
    }
    return v0;
}
