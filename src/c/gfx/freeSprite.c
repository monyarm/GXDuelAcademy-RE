#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void FreeSprite(u8 *arg0) {
    if (SysState.unk_1D4 != 0) {
        *(u16 *)(arg0 + 0x0C) = (*(u16 *)(arg0 + 0x0C) & 0xFCFE) | 0x200;
        *(u16 *)(arg0 + 0x14) = 0x7F;
    }
}
