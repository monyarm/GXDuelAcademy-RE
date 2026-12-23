#include "global.h"
#include "game/calendar.h"

s32 StructDateToDays(struct Date *date) {
    return DateToDays(date->year, date->month, date->day);
}
