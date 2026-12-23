#ifndef GAME_SAVE_H
#define GAME_SAVE_H

#include "structs/SaveData.h"

/* the checksum of the save data from its start up to the field that holds it */
#define DEFINE_CHECKSUM(name, seed, field)     \
    u16 name(void) {                           \
        u16 sum = seed;                        \
        const u16 *p = (const u16 *)&SaveData; \
                                               \
        while (p != &field) {                  \
            sum += *p++;                       \
            sum = ~sum;                        \
        }                                      \
        return sum;                            \
    }

#endif
