#include "global.h"
#include "game/random.h"
#include "game/event.h"

/* 0..count - 1, for a switch command */
s32 EventRandom(const u16 *args) {
    s32 count = args[0];

    if (count != 0) EventWork.result = RANDOM(count);
    else EventWork.result = count;
    return 1;
}
