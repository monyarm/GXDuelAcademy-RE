#include "global.h"

s32 HalfRoundedUp(s32 value) {
    value = value * 5 + 5;
    return value / 10;
}
