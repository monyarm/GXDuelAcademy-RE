#include "global.h"
#include "event_ids.h"
#include "game/calendar.h"
#include "characters.h"
#include "flags.h"
#include "game/plan.h"
#include "schedule.h"
#include "structs/Date.h"
#include "structs/SysState.h"

void DaysToDate(u32 days, struct Date *date);
s32 PlanFixedEvents(void);
void PlanWeekEvents(void);
void RestockPacks(void);
u16 GetFlag(Flag16 flag);
void SetFlag(Flag16 flag);
void ClearFlag(Flag16 flag);

/* on a new day the fixed events, and a word about staying indoors to who has not left the room; on Saturdays
   new stock for the shop, on Mondays the week's events */
void PlanPartOfDay(u16 new_day) {
    struct Date date;

    DaysToDate(SaveData.today, &date);
    SysState.rooms_set_up = 0;
    SysState.map_area = 0xFFFF;
    if (new_day == 1) {
        while (PlanFixedEvents() == 1);
        if (WEEKDAY(SaveData.today) <= MONDAY && !GetFlag(FLAG_LEFT_MY_ROOM) &&
            SaveData.player.dorm == DORM_SLIFER && SaveData.today > 180 &&
            !GetFlag(FLAG_CHUMLEY_CHEERED_ME_UP) && !GetFlag(FLAG_HEARD_STAYING_INDOORS)) {
            struct SaveDay rumor;

            rumor.day = TODAY;
            rumor.character = 0;
            SET_HIDDEN_PLAN(rumor, SCHEDULE_EVENT, ROOM_SLIFER_RED_DORM_YOUR_ROOM);
            rumor.event = EVENT_STAYING_INDOORS_RUMOR;
            rumor.period = PERIOD_MORNING;
            /* the first free part of today */
            while (FindSaveDay(SaveData.today, rumor.period)) {
                rumor.period++;
                if (rumor.period == PERIOD_CURRENT_PERIOD) break;
            }
            if (rumor.period != PERIOD_CURRENT_PERIOD) AddSaveDay(&rumor);
        }
        ClearFlag(FLAG_LEFT_MY_ROOM);
    }
    if (WEEKDAY(SaveData.today) == SATURDAY && SaveData.period == PERIOD_MORNING) RestockPacks();
    if (WEEKDAY(SaveData.today) == MONDAY && SaveData.period == PERIOD_MORNING &&
        !GetFlag(FLAG_WEEK_PLANNED)) {
        PlanWeekEvents();
        SetFlag(FLAG_WEEK_PLANNED);
    }
}
