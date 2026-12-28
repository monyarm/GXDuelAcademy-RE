#include "global.h"

s32 CountSjisCharacters(u8 *text) {
    u8 *p;
    s32 count;
    p = text;
    count = 0;
    while (*p != 0) {
        p = p + 2;
        count = count + 1;
    }
    return count;
}
