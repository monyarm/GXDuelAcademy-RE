#include "global.h"

void PushFormatStack(u32 value, s32 *stack, u16 *depth) {
    if (*depth <= 7) {
        stack[*depth] = value;
        *depth = *depth + 1;
    }
}
