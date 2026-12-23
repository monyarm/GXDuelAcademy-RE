#include "global.h"

s32 F_0800BCF8(void) {
    if (FadeOutDuelResults() != 0) {
        return 1;
    } else {
        return 0;
    }
}
