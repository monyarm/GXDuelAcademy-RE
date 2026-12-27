#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* an insertion sort, the latest day and period first */
void SortSaveDays(void) {
    struct SaveDay *day = &SaveData.days[1];
    u32 i;

    for (i = 1; i < DAYS_COUNT; i++) {
        struct SaveDay *place = day - 1;
        struct SaveDay moved = *day;
        u32 moved_day = day->day;

        while (place->day < (u16)moved_day) {
            place[1] = place[0];
            place--;
        }
        while (place->day == moved.day && place->period < moved.period) {
            place[1] = place[0];
            place--;
        }
        place[1] = moved;
        day++;
    }
    SaveData.day_count &= DAY_COUNT_MASK;
    UpdateHeadChecksum();
}
