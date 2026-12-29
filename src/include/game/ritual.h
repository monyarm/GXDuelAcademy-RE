#ifndef GAME_RITUAL_H
#define GAME_RITUAL_H

#include "structs/RitualEntry.h"

/* sorted, an empty entry behind the RITUAL_COUNT (card_ids.h) of them */
extern const struct RitualEntry ritual_table[];

/* whether some monsters can be the Tributes for a Ritual Monster */
enum RitualCheck
{
    RITUAL_POSSIBLE = 0,
    RITUAL_LEVELS_TOO_LOW = 1,
    RITUAL_LEVELS_TOO_HIGH = 2,   /* only where they must be exactly the monster's */
    RITUAL_TOO_MANY_TRIBUTES = 3, /* enough without the one with the lowest Level */
    RITUAL_NO_FREE_ZONE = 4,
    RITUAL_NO_RITUAL_MONSTER = 5,
};
typedef enum RitualCheck RitualCheck8 __attribute__((mode(QI)));
typedef enum RitualCheck RitualCheck16 __attribute__((mode(HI)));
typedef enum RitualCheck RitualCheck32 __attribute__((mode(SI)));

#endif
