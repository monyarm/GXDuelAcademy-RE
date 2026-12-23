#include "global.h"

s32 CheckLeapYear(u16 year) {
    if ((u16)(year % 400u) == 0) return 1;
    if ((u16)(year % 100u) == 0) return 0;
    if ((year & 3) == 0) return 1;
    return 0;
}
