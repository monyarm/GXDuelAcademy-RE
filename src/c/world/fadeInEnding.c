#include "global.h"

s32 FadeInEnding(void) {
    if (FadeIn(1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
