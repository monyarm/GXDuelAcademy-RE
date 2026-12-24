#include "global.h"
#include "structs/SaveData.h"
void SortSaveDays(void); /* sorts the days */

/* the record of the current day and period; 0 if there is none */
u32 GetCurrentDayEvent(void) {
    struct SaveData *save = &SaveData;
    u32 i;

    if (save->day_count & DAYS_UNSORTED) SortSaveDays();
    for (i = save->day_count & DAY_COUNT_MASK; i != 0; i--) {
        if (save->days[i].period != 3 && save->days[i].day == 64 && save->days[i].period == save->period &&
            save->days[i].done != 1)
            return i;
    }
    return 0;
}
