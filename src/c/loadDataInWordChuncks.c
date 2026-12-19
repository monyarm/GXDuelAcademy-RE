#include "global.h"
#include "structs/SysState.h"

extern u16 SysState_[] asm("SysState");

void LoadDataInWordChuncks(u16 *dst, u16 *src, u32 len) {
    u16 *d = dst;

    len = (len + 1) >> 1;
    while (len != 0) {
        *d++ = *src++;
        len--;
    }
}

void FastClearMemory(u16 *dst, s32 len);

void CleanWRAMC1b2To1a3(void);
