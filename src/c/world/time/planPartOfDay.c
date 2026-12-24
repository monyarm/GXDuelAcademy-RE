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
u16 GetFlag(u16 flag);
void SetFlag(u16 flag);
void ClearFlag(u16 flag);

/* planned events, on Saturdays new packs and on Sundays the week's plan */
void PlanPartOfDay(u16 kind) {
    struct Date date;

    DaysToDate(SaveData.today, &date);
    SysState.rooms_set_up = 0;
    SysState.unk_220 = 0xFFFF;
    if (kind == 1) {
        while (PlanFixedEvents() == 1);
        if (WEEKDAY(SaveData.today) <= 1 && !GetFlag(FLAG_LEFT_MY_ROOM) &&
            SaveData.player.dorm == DORM_SLIFER && SaveData.today > 180 &&
            !GetFlag(FLAG_CHUMLEY_CHEERED_ME_UP) && !GetFlag(FLAG_HEARD_STAYING_INDOORS)) {
            struct SaveDay visit;

            visit.day = TODAY;
            visit.character = 0;
            visit.room = ROOM_SLIFER_RED_DORM_YOUR_ROOM;
            visit.unk_3_4 = 7;
            visit.kind = SCHEDULE_EVENT;
            visit.unk_4_4 = 0;
            visit.unk_6_0 = 1;
            visit.event = EVENT_STAYING_INDOORS_RUMOR;
            visit.period = PERIOD_MORNING;
            while (FindSaveDay(SaveData.today, visit.period)) {
                visit.period++;
                if (visit.period == 3) break;
            }
            if (visit.period != 3) AddSaveDay(&visit);
        }
        ClearFlag(FLAG_LEFT_MY_ROOM);
    }
    if (WEEKDAY(SaveData.today) == SATURDAY && SaveData.period == 0) RestockPacks();
    if (WEEKDAY(SaveData.today) == MONDAY && SaveData.period == 0 && !GetFlag(FLAG_WEEK_PLANNED)) {
        PlanWeekEvents();
        SetFlag(FLAG_WEEK_PLANNED);
    }
}
