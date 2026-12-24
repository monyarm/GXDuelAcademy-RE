#include "global.h"
#include "structs/SaveData.h"
void SortSaveDays(void); /* sorts the days */
void UpdateHeadChecksum(void);

/* the last record that lies after the current day and period; 0 if there is none */
u32 FindNextEvent(void) {
    struct SaveData *save = &SaveData;
    u32 i, found;

    if (save->day_count & DAYS_UNSORTED) {
        SortSaveDays();
        UpdateHeadChecksum();
    }
    found = 0;
    for (i = save->day_count & DAY_COUNT_MASK; i != 0; i--) {
        if (save->days[i].day > 63 && save->days[i].period != 3 &&
            (save->days[i].day != 64 || save->days[i].period > save->period)) {
            found = i;
            break;
        }
    }
    return found;
}
