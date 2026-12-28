#include "global.h"
#include "game/plan.h"

void ClearFreeTimes(u16 *times) {
    u32 i;

    for (i = 0; i < FREE_TIME_COUNT; i++) *times++ = FREE_TIME_NONE;
}
