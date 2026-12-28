#include "global.h"
#include "structs/Duelist.h"

u32 SetDuelTimers(u32 seconds) {
    Duelist[0].timer = seconds;
    Duelist[1].timer = seconds;
    return seconds;
}
