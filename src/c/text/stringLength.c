#include "global.h"

s32 StringLength(u8 *text) {
    u8 *p;
    s32 length;
    p = text;
    length = 0;
    while (*p != 0) {
        length = length + 1;
        p = p + 1;
    }
    return length;
}
