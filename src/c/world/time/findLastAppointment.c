#include "global.h"
#include "structs/SaveData.h"

/* the last one with a character from day `from` to day `to` that has not been kept: its place in SaveData.days, or 0 */
u32 FindLastAppointment(u32 from, u32 to, enum Character character) {
    u32 before = SaveData.day_count & DAY_COUNT_MASK;
    u32 i;
    u32 day;

    if (before == 0) return 0;
    do {
        i = before;
        day = SaveData.days[before].day;
        before--;
        if (day >= from && day <= to && SaveData.days[i].kind == 3 &&
            SaveData.days[i].character == character && SaveData.days[i].done != 1)
            return i;
    } while (before != 0);
    return 0;
}
