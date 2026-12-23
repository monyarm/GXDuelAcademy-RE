#include "global.h"
#include "structs/TextState.h"

/* binary search in a sorted table: the index of the first record equal to the key, `count` if there is none */
u32 BinarySearch(const void *key, const u8 *base, u16 count, u16 size,
                 s32 (*compare)(const void *, const void *)) {
    s32 low = 0;
    s32 high = count - 1;

    do {
        s32 middle = (high + low) / 2;
        const u8 *record = base + size * middle;
        s32 order = compare(key, record);

        if (order == 0) {
            const u8 *previous;

            high = middle - 1;
            previous = (const u8 *)(high * size + (u32)base);
            while (record > base && compare(key, previous) == 0) {
                record = previous;
                previous -= size;
                high--;
            }
            return high + 1;
        }
        if (order < 0) high = middle - 1;
        else low = middle + 1;
    } while (high >= low);
    return count;
}
