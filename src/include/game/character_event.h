#ifndef GAME_CHARACTER_EVENT_H
#define GAME_CHARACTER_EVENT_H

#include "structs/SaveData.h"

/* the event of a duel with a character, by the player's rank: 1 and 2, 3 to 10, the others */
#define EVENT_BY_RANK(rank, top, middle, low) \
    if ((rank) <= 2u) event = top;            \
    else if ((rank) <= 10u) event = middle;   \
    else event = low

#endif
