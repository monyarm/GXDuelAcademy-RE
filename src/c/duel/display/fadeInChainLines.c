#include "global.h"

s32 FadeInChainLines(void) {
    DrawChainLines();
    return (u16)FadeInChainBanner();
}
