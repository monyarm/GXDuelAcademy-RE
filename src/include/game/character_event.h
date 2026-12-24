#ifndef GAME_CHARACTER_EVENT_H
#define GAME_CHARACTER_EVENT_H

#include "characters.h"
#include "event_ids.h"
#include "structs/SaveData.h"
#include "upper.h"

/* the event of a duel (kind DUEL) or an appointment (APPOINTMENT) with a character, by the player's rank */
#define EVENT_BY_RANK(rank, Name, kind)   \
    EVENT_BY_HIGH_RANK(rank, Name, kind); \
    else event = ENUM_NAME(EVENT_, Name, _##kind##_LOW)
/* with a character who does not duel a low rank */
#define EVENT_BY_HIGH_RANK(rank, Name, kind)                                                       \
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES)) event = ENUM_NAME(EVENT_, Name, _##kind##_TOP); \
    else if (RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST)) event = ENUM_NAME(EVENT_, Name, _##kind##_MIDDLE)

#endif
