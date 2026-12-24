#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* puts an event after the others, to be sorted later; returns 0 when the list is full */
u32 AppendSaveDay(struct SaveDay *day) {
    u32 count, added;

    day->done = 0;
    count = SaveData.day_count & DAY_COUNT_MASK;
    if (count > 380) added = 0;
    else {
        SaveData.days[count + 1] = *day;
        SaveData.day_count = (u16)(SaveData.day_count + 1) | DAYS_UNSORTED;
        UpdateHeadChecksum();
        added = 1;
    }
    return added;
}
