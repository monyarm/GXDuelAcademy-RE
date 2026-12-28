#include "global.h"

u32 PopFormatStack(u32 *stack, u16 *depth) {
    u32 count = *depth;
    u32 value;
    if (count == 0) return 0;
    *depth = count - 1;
    count = *depth;
    value = stack[count];
    stack[count] = 0;
    return value;
}
