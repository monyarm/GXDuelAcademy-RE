#include "global.h"
#include "structs/SysState.h"

extern u16 SysState_[] asm("SysState");

void LoadDataInWordChuncks(u16 *dst, u16 *src, u32 len);

void FastClearMemory(u16 *dst, s32 len) {
    u16 *d = dst;

    len = (len + 1) / 2;
    while (len != 0) {
        *d++ = 0;
        len--;
    }
}

void CleanWRAMC1b2To1a3(void);
