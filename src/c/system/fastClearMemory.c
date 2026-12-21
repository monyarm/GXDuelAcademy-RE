#include "global.h"
#include "structs/SysState.h"

void FastClearMemory(u16 *dst, s32 len) {
    u16 *d = dst;

    len = (len + 1) / 2;
    while (len != 0) {
        *d++ = 0;
        len--;
    }
}
