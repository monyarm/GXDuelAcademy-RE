#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

/* puts an event into the list of days, which is sorted by day and period; returns 0 when it is full */
s32 AddSaveDay(struct SaveDay *day) {
    struct SaveDay *place = &SaveData.days[1];
    u32 i;

    day->done = 0;
    for (i = 1; i <= 383; i++, place++) {
        if (place->day > day->day ||
            (place->day == day->day && place->period > day->period && place->period != 3))
            continue;
        {
            s32 last = SaveData.day_count & DAY_COUNT_MASK;
            s32 count = last + 1;
            struct SaveDay *to;

            if (count > 383) count = 383;
            to = &SaveData.days[count];
            if (last == 383 && to->day > 63) goto full;
            for (last = count; last > i; last--) {
                *to = to[-1];
                to--;
            }
            *place = *day;
            if ((SaveData.day_count & DAY_COUNT_MASK) <= 382u) SaveData.day_count++;
        }
        break;
    }
end:
    UpdateHeadChecksum();
    if (i == 384) goto fail;
    return 1;
full:
    i = 384;
    goto end;
fail:
    return 0;
}
