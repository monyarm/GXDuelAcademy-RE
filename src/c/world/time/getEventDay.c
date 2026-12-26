#include "global.h"

#include "structs/SaveData.h"

/* a date as a day number; today if it is over */
u32 GetEventDay(u32 year, u32 month, u32 day) {
    u32 days = DateToDays(year, month, day);

    if (SaveData.today > days) days = SaveData.today;
    return days;
}
