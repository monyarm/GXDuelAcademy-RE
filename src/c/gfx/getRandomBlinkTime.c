#include "global.h"

s32 GetRandomBlinkTime(void) {
    return Mod(Random(), 180) + 240;
}
