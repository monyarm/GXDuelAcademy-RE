#include "global.h"

/* strcmp */
s32 CompareStrings(const u8 *a, const u8 *b) {
    while (*a == *b) {
        if (*a == 0) return 0;
        a++;
        b++;
    }
    return *a - *b;
}
