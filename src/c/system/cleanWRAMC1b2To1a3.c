#include "global.h"
#include "structs/SysState.h"

void CleanWRAMC1b2To1a3(void) {
    s32 i;

    for (i = 0; i < 16; i++) SysState.key_log[i] = 0;
}
