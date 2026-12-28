#include "global.h"

s32 PlayDemoDuel(void) {
    u16 result;
    result = RunScriptedDuel();
    RunDuelOverlay();
    return result;
}
