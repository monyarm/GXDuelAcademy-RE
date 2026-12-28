#include "global.h"

/* strcmp */
s32 CompareStrings(const u8 *first, const u8 *second) {
    while (*first == *second) {
        if (*first == 0) return 0;
        first++;
        second++;
    }
    return *first - *second;
}
