#include "global.h"
#include "game/plan.h"
#include "schedule.h"

/* the event of the night before a October day, or 0 */
u32 GetOctoberEveEvent(void) {
    u32 event = 0;
    u32 index = FindSaveDay(SaveData.week_day + 1, 3);

    if (index != 0 && SaveData.days[index].kind == SCHEDULE_OCTOBER_DAY) event = 496;
    return event;
}
