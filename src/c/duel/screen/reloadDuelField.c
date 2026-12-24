#include "global.h"

s32 ReloadDuelField(void) {
    if (LoadDuelField() != 0) {
        return 1;
    } else {
        return 0;
    }
}
