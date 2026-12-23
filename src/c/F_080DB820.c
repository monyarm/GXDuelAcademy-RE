#include "global.h"

extern u32 EndingScreen;

void F_080DB820(void) {
    FastClearMemory(&EndingScreen, 128);
}
