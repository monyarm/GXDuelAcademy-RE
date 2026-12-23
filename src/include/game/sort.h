#ifndef GAME_SORT_H
#define GAME_SORT_H

#include "global.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* sorts `count` items of `size` bytes; compare: negative if the two neighbours have to change places */
#define DEFINE_BUBBLE_SORT(name)                                                            \
    void name(u8 *items, u16 count, u16 size, s32 (*compare)(const void *, const void *)) { \
        s32 last = count - 1;                                                               \
        u32 words = (size + 3) / 4u;                                                        \
        s32 i, swapped;                                                                     \
                                                                                            \
        do {                                                                                \
            swapped = 0;                                                                    \
            for (i = 0; i < last; i++) {                                                    \
                u8 *first = items + size * i;                                               \
                u8 *second = items + size * (i + 1);                                        \
                                                                                            \
                if (compare(first, second) < 0) {                                           \
                    u8 copy[words * 4];                                                     \
                                                                                            \
                    LoadDataInWordChuncks(copy, first, size);                               \
                    LoadDataInWordChuncks(first, second, size);                             \
                    LoadDataInWordChuncks(second, copy, size);                              \
                    swapped = 1;                                                            \
                }                                                                           \
            }                                                                               \
        } while (swapped);                                                                  \
    }

/* where the text of an id starts, in a table sorted by id */
struct TextOffset
{
    s32 id;
    s32 offset;
};

/* binary search for the text of an id, NULL if the table (its last entry: `last`) does not have it */
#define DEFINE_FIND_TEXT(name, table, texts, last)                           \
    extern const struct TextOffset table[];                                  \
                                                                             \
    const char *name(s32 id) {                                               \
        s32 low = 0, high = last;                                            \
                                                                             \
        while (1) {                                                          \
            s32 middle = (low + high) / 2;                                   \
                                                                             \
            if (id == table[middle].id) return texts + table[middle].offset; \
            if (id == table[low].id) return texts + table[low].offset;       \
            if (id == table[high].id) return texts + table[high].offset;     \
            if (low == high) return NULL;                                    \
            if (id > table[middle].id) low = middle;                         \
            if (id < table[middle].id) high = middle;                        \
            if ((low + high) / 2 == middle) low = high;                      \
        }                                                                    \
    }

#endif
