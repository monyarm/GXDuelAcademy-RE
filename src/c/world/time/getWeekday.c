#include "global.h"
#include "game/calendar.h"

s32 GetWeekday(s32 year, s32 month, s32 day) {
    return DateToDays(year, month, day) % 7;
}
