#include "global.h"

s32 SwapListEntries(u16 *entries, u32 i, u32 j) {
    s32 first;
    s32 second;
    first = entries[i];
    second = entries[j];
    entries[i] = second;
    entries[j] = first;
    return second;
}
