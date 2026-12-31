#include "global.h"
#include "game/plan.h"
#include "structs/SaveData.h"

/* The record of the given period of a day, 0 if there is none. The records are sorted, the latest day first. */
s32 FindSaveDay(u32 day, Period32 period) {
    s32 number = day - SaveData.today + TODAY;
    s32 first = 1;
    s32 last = SaveData.day_count & DAY_COUNT_MASK;
    s32 found;
    u32 i;

    if (last == 0) return 0;

    found = 0;
    do {
        if (SaveData.days[first].day < number || SaveData.days[last].day > number) return 0;
        i = (first + last) >> 1;
        if (SaveData.days[i].day == number) {
            found = i;
            break;
        }
        if (number > SaveData.days[i].day) {
            last = i - 1;
        } else {
            first = i + 1;
        }
    } while (first <= last);
    if (found == 0) return 0;

    i = found;
    do {
        if (SaveData.days[i].period == period) return i;
        i++;
    } while (SaveData.days[i].day == number && i <= (SaveData.day_count & DAY_COUNT_MASK));
    i = found;
    do {
        if (SaveData.days[i].period == period) return i;
        i--;
    } while (SaveData.days[i].day == number && i != 0);
    return 0;
}
