#include "global.h"

s32 PlayDemoDuel(void) {
    u16 v0;
    v0 = RunScriptedDuel();
    F_0800624C();
    return v0;
}
