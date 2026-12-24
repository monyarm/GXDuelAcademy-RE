#include "global.h"

s32 WaitForChainLines(void) {
    DrawChainLines();
    return (u16)WaitForChainBanner();
}
