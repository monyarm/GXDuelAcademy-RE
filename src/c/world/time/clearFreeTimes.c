#include "global.h"
#include "game/plan.h"

/* empties a list of free times */
void ClearFreeTimes(u16 *times) {
    u32 i;

    for (i = 0; i < 16; i++) *times++ = 0xFFF;
}
