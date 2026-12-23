#include "global.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* the tiles of a day on another ground than colour 0 */
#define COPY_DAY(color)                           \
    for (i = 0; i < size; i++) {                  \
        u32 right = *src++;                       \
        u32 left = right & 15;                    \
                                                  \
        right >>= 4;                              \
        if (left == 0) left = color;              \
        if (right == 0) right = color;            \
        *dst++ = (left & 15) | (right & 15) << 4; \
    }

/* copies the tiles of a calendar's days `first` to `last`, Saturdays and Sundays on another ground */
void CopyCalendarDayTiles(u8 *dst, const u8 *src, u16 first, u16 last, u16 week_day) {
    s32 size = 32;
    s32 day, i;

    for (day = first; day <= last; day++) {
        s32 before, column;

        if (day > 19) size = 64;
        before = week_day - 1;
        column = (day + before) % 7;
        if (column == 6) {
            COPY_DAY(2);
        } else if (column == 0) {
            COPY_DAY(1);
        } else {
            LoadDataInWordChuncks(dst, src, size);
            dst += size;
            src += size;
        }
    }
}
