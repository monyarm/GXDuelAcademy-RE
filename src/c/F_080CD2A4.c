#include "global.h"
#include "characters.h"
#include "flags.h"
#include "structs/Date.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 AddSaveDay(struct SaveDay *day);
s32 FindSaveDay(u32 day, u32 period);
void DaysToDate(u32 days, struct Date *date);
s32 PlanFixedEvents(void);
void F_080CF798(void);
void RestockPacks(void);
u16 GetFlag(u16 flag);
void SetFlag(u16 flag);
void ClearFlag(u16 flag);

/* what a new part of the day brings: planned events, on Saturdays new packs and on Sundays the week's plan */
void F_080CD2A4(u16 kind) {
    struct Date date;

    DaysToDate(SaveData.week_day, &date);
    SysState.unk_222_5 = 0;
    SysState.unk_220 = 0xFFFF;
    if (kind == 1) {
        while (PlanFixedEvents() == 1);
        if (SaveData.week_day % 7 <= 1 && !GetFlag(FLAG_LEFT_MY_ROOM) && SaveData.dorm == DORM_SLIFER &&
            SaveData.week_day > 180 && !GetFlag(FLAG_CHUMLEY_CHEERED_ME_UP) &&
            !GetFlag(FLAG_HEARD_STAYING_INDOORS)) {
            struct SaveDay visit;

            visit.day = 64;
            visit.character = 0;
            visit.room = 20;
            visit.unk_3_4 = 7;
            visit.kind = 1;
            visit.unk_4_4 = 0;
            visit.unk_6_0 = 1;
            visit.script = 484;
            visit.period = 0;
            while (FindSaveDay(SaveData.week_day, visit.period)) {
                visit.period++;
                if (visit.period == 3) break;
            }
            if (visit.period != 3) AddSaveDay(&visit);
        }
        ClearFlag(FLAG_LEFT_MY_ROOM);
    }
    if (SaveData.week_day % 7 == 6 && SaveData.period == 0) RestockPacks();
    if (SaveData.week_day % 7 == 1 && SaveData.period == 0 && !GetFlag(FLAG_WEEK_PLANNED)) {
        F_080CF798();
        SetFlag(FLAG_WEEK_PLANNED);
    }
}
