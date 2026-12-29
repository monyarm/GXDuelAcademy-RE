#include "global.h"
#include "structs/SaveData.h"

s32 FindSaveDay(u32 day, Period32 period);
void SortSaveDays(void);
void UpdateHeadChecksum(void);

/* to the nearest day before it whose period is free; 0 when there is no such event */
s32 MoveEventEarlier(s32 day, u32 period) {
    u32 wanted = period;
    s32 from = day;
    s32 back = 0;
    s32 i = FindSaveDay(day, period);
    s32 old;

    if (!i) return 0;
    old = SaveData.days[i].day;
    while (1) {
        back++;
        if (FindSaveDay(from - back, wanted) == 0) {
            SaveData.days[i].day = old - back;
            break;
        }
    }
    SortSaveDays();
    UpdateHeadChecksum();
    return 1;
}
