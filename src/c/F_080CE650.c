#include "global.h"
#include "structs/SaveData.h"

s32 FindSaveDay(u32 day, u32 period);

/* the event of the night before a planned event of kind 9, or 0 */
u32 F_080CE650(void) {
    u32 event = 0;
    u32 index = FindSaveDay(SaveData.week_day + 1, 3);

    if (index != 0 && SaveData.days[index].kind == 9) event = 496;
    return event;
}
