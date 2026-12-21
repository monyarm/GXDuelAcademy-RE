#include "global.h"
#include "structs/SysState.h"

void BgResetHorizontalOffsets(void) {
    REG_BG0HOFS = 0;
    REG_BG1HOFS = 0;
    REG_BG2HOFS = 0;
    REG_BG3HOFS = 0;
}
