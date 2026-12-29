#include "global.h"
#include "event_ids.h"
#include "game/plan.h"
#include "schedule.h"

/* 0 for none */
u32 GetCardLimitsEveEvent(void) {
    enum Event event = 0;
    u32 index = FindSaveDay(SaveData.today + 1, 3);

    if (index != 0 && SaveData.days[index].kind == SCHEDULE_CARD_LIMITS) event = EVENT_CARD_LIMITS_EVE;
    return event;
}
