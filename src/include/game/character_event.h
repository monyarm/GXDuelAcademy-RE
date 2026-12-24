#ifndef GAME_CHARACTER_EVENT_H
#define GAME_CHARACTER_EVENT_H

#include "characters.h"
#include "event_ids.h"
#include "structs/SaveData.h"
#include "upper.h"

/* the event of a duel (kind DUEL) or an appointment (APPOINTMENT) with a character, by the player's rank */
#define EVENT_BY_RANK(rank, Name, kind)                                                                    \
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES)) event = ENUM_NAME(EVENT_, Name, _##kind##_TOP);         \
    else if (RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST)) event = ENUM_NAME(EVENT_, Name, _##kind##_MIDDLE); \
    else event = ENUM_NAME(EVENT_, Name, _##kind##_LOW)
/* with a character who does not duel a low rank */
#define EVENT_BY_HIGH_RANK(rank, Name, kind)                                                       \
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES)) event = ENUM_NAME(EVENT_, Name, _##kind##_TOP); \
    else if (RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST)) event = ENUM_NAME(EVENT_, Name, _##kind##_MIDDLE)

/* there is none, but functions for it */
#define UPPER_Character27 27
#define CHARACTER_27      27

/* the characters that can be found in a room, as their functions Get<Name>Event (the event of meeting them
   there) and Get<Name>AppointmentEvent spell them */
#define EACH_CHARACTER(X) \
    X(Jaden)              \
    X(Syrus)              \
    X(Chumley)            \
    X(Bastion)            \
    X(Alexis)             \
    X(Chazz)              \
    X(Zane)               \
    X(Crowler)            \
    X(Banner)             \
    X(Fontaine)           \
    X(Sartyr)             \
    X(Jasmine)            \
    X(Mindy)              \
    X(Brier)              \
    X(Beauregard)         \
    X(Dimitri)            \
    X(Damon)              \
    X(Torrey)             \
    X(Blair)              \
    X(Blair1)             \
    X(Gerard)             \
    X(CronyA)             \
    X(CronyB)             \
    X(ShadowDuelist)      \
    X(MysteryDuelist)     \
    X(Character27)        \
    X(Sheppard)           \
    X(Dorothy)            \
    X(Sadie)              \
    X(Proctor)

#endif
