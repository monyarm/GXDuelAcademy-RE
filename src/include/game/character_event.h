#ifndef GAME_CHARACTER_EVENT_H
#define GAME_CHARACTER_EVENT_H

#include "characters.h"
#include "event_ids.h"
#include "structs/SaveData.h"

/* the event of a duel (or an appointment) with a character, by the player's rank */
#define EVENT_BY_RANK(rank, name)                                              \
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES)) event = name##_TOP;         \
    else if (RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST)) event = name##_MIDDLE; \
    else event = name##_LOW
/* with a character who does not duel a low rank */
#define EVENT_BY_HIGH_RANK(rank, name)                                 \
    if (RANK_AT_LEAST(rank, RANK_PRINCE_OF_GAMES)) event = name##_TOP; \
    else if (RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST)) event = name##_MIDDLE

/* the characters that can be found in a room, with the name in their functions Get<Name>Event (the event of
   meeting them there) and Get<Name>AppointmentEvent */
#define EACH_CHARACTER(X)                        \
    X(CHARACTER_JADEN, Jaden)                    \
    X(CHARACTER_SYRUS, Syrus)                    \
    X(CHARACTER_CHUMLEY, Chumley)                \
    X(CHARACTER_BASTION, Bastion)                \
    X(CHARACTER_ALEXIS, Alexis)                  \
    X(CHARACTER_CHAZZ, Chazz)                    \
    X(CHARACTER_ZANE, Zane)                      \
    X(CHARACTER_CROWLER, Crowler)                \
    X(CHARACTER_BANNER, Banner)                  \
    X(CHARACTER_FONTAINE, Fontaine)              \
    X(CHARACTER_SARTYR, Sartyr)                  \
    X(CHARACTER_JASMINE, Jasmine)                \
    X(CHARACTER_MINDY, Mindy)                    \
    X(CHARACTER_BRIER, Brier)                    \
    X(CHARACTER_BEAUREGARD, Beauregard)          \
    X(CHARACTER_DIMITRI, Dimitri)                \
    X(CHARACTER_DAMON, Damon)                    \
    X(CHARACTER_TORREY, Torrey)                  \
    X(CHARACTER_BLAIR, Blair)                    \
    X(CHARACTER_BLAIR_1, Blair1)                 \
    X(CHARACTER_GERARD, Gerard)                  \
    X(CHARACTER_CRONY_A, CronyA)                 \
    X(CHARACTER_CRONY_B, CronyB)                 \
    X(CHARACTER_SHADOW_DUELIST, ShadowDuelist)   \
    X(CHARACTER_MYSTERY_DUELIST, MysteryDuelist) \
    X(27, Character27)                           \
    X(CHARACTER_SHEPPARD, Sheppard)              \
    X(CHARACTER_DOROTHY, Dorothy)                \
    X(CHARACTER_SADIE, Sadie)                    \
    X(CHARACTER_PROCTOR, Proctor)

#endif
