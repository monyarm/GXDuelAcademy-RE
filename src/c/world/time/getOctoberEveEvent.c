#include "global.h"
#include "game/plan.h"
#include "schedule.h"

/* 0 for none */
u32 GetOctoberEveEvent(void) {
    u32 event = 0;
    u32 index = FindSaveDay(SaveData.today + 1, 3);

    if (index != 0 && SaveData.days[index].kind == SCHEDULE_OCTOBER_DAY) event = 496;
    return event;
}
