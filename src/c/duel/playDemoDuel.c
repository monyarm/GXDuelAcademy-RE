#include "global.h"

s32 PlayDemoDuel(void) {
    u16 v0;
    v0 = RunScriptedDuel();
    RunDuelOverlay();
    return v0;
}
