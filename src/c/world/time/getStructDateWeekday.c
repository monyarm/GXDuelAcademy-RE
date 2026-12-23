#include "global.h"
#include "game/calendar.h"

s32 GetStructDateWeekday(struct Date *date) {
    return DateToDays(date->year, date->month, date->day) % 7;
}
