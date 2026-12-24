#include "global.h"
#include "game/calendar.h"
#include "characters.h"
#include "counters.h"
#include "event_ids.h"
#include "flags.h"
#include "game/character_event.h"
#include "game/event.h"
#include "game/plan.h"
#include "game/random.h"
#include "rooms.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, u32 stat);

/* The event of meeting each character in a room (SetRoomEvent). The original reads the rank for each test in
   some of these functions and once in others: `rank` is SaveData.player.rank or a local. */
#define RANK       SaveData.player.rank
#define RANK_LOCAL u32 rank = RANK;
#define NO_RANK_LOCAL

/* the event of the first meeting; Alexis and Zane are met in the story and have none */
#define EVENT_MEET_ALEXIS 1
#define EVENT_MEET_ZANE   1
#define MEET(NAME) \
    if (!SaveData.characters[CHARACTER_##NAME].met) event = EVENT_MEET_##NAME

#define DEFINE_DUEL(Name, NAME, LOCAL, rank_)      \
    u32 Get##Name##Event(void) {                   \
        u32 event = 0;                             \
        LOCAL                                      \
                                                   \
        EVENT_BY_RANK(rank_, EVENT_##NAME##_DUEL); \
        return event;                              \
    }
#define DEFINE_MEET_OR_DUEL(Name, NAME, LOCAL, rank_, BY_RANK) \
    u32 Get##Name##Event(void) {                               \
        u32 event = 0;                                         \
        LOCAL                                                  \
                                                               \
        MEET(NAME);                                            \
        if (event == 0) {                                      \
            BY_RANK(rank_, EVENT_##NAME##_DUEL);               \
        }                                                      \
        return event;                                          \
    }
/* duels only the best */
#define DEFINE_DUEL_TOP_RANK(Name, NAME)                                                \
    u32 Get##Name##Event(void) {                                                        \
        u32 event = 0;                                                                  \
                                                                                        \
        if (RANK_AT_LEAST(RANK, RANK_PRINCE_OF_GAMES)) event = EVENT_##NAME##_DUEL_TOP; \
        return event;                                                                   \
    }
/* a bug of the original, which does no harm: these do not return the 0 */
#define DEFINE_NO_VALUE(Name) \
    u32 Get##Name##Event(void) {}

u32 GetJadenEvent(u32 room) {
    u32 event = 0;

    if (SaveData.counters[COUNTER_BLAIR_1_ARRIVED].running &&
        SaveData.counters[COUNTER_BLAIR_1_ARRIVED].count == 0 && room == ROOM_HARBOR_HARBOR &&
        !GetFlag(FLAG_SAW_HEROES_SCOLDED)) {
        u32 duels = GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_WINS);

        if (duels > (u32)GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_DUELS) >> 1)
            event = EVENT_HEROES_SCOLDED;
    }
    if (event == 0) {
        EVENT_BY_RANK(RANK, EVENT_JADEN_DUEL);
    }
    return event;
}

u32 GetSyrusEvent(void) {
    u32 event = 0;

    if (RANK <= RANK_AVERAGE_DUELIST && SaveData.period == PERIOD_MORNING &&
        GetDuelStatByType(CHARACTER_SYRUS, DUEL_STAT_DUELS) > 0 && !GetFlag(FLAG_SAW_POWER_BOND) &&
        !FindSaveDay(SaveData.today, PERIOD_NIGHT) && !FindSaveDay(SaveData.today, PERIOD_AFTERNOON) &&
        RANDOM(3) == 0)
        event = EVENT_POWER_BOND;
    if (event == 0) {
        EVENT_BY_RANK(RANK, EVENT_SYRUS_DUEL);
    }
    return event;
}

DEFINE_DUEL(Chumley, CHUMLEY, NO_RANK_LOCAL, RANK)
DEFINE_MEET_OR_DUEL(Bastion, BASTION, RANK_LOCAL, RANK, EVENT_BY_RANK)

u32 GetAlexisEvent(u32 room) {
    u32 event = 0;
    u32 rank = RANK;

    MEET(ALEXIS);
    if (event == 0) {
        if (SaveData.today > 91 && WEEKDAY(SaveData.today) == SATURDAY && SaveData.period == PERIOD_NIGHT &&
            room == ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM && !GetFlag(FLAG_BEAT_OBELISK_QUEENS))
            event = EVENT_OBELISK_QUEENS;
        if (event == 0) {
            EVENT_BY_RANK(rank, EVENT_ALEXIS_DUEL);
        }
    }
    return event;
}

DEFINE_MEET_OR_DUEL(Chazz, CHAZZ, RANK_LOCAL, rank, EVENT_BY_RANK)
DEFINE_MEET_OR_DUEL(Zane, ZANE, RANK_LOCAL, rank, EVENT_BY_RANK)
DEFINE_DUEL(Crowler, CROWLER, RANK_LOCAL, rank)

u32 GetBannerEvent(u32 room) {
    u32 event = 0;
    u32 rank = RANK;
    u32 dorm = SaveData.player.dorm;

    if (dorm == DORM_SLIFER && SaveData.counters[COUNTER_WINS_AGAINST_JADEN].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_SYRUS].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_CHUMLEY].count > 2u &&
        SaveData.counters[COUNTER_WINS_AGAINST_BANNER].count > 4u &&
        room == ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM)
        event = EVENT_REAL_HEADMASTER;
    if (event == 0) {
        EVENT_BY_RANK(rank, EVENT_BANNER_DUEL);
    }
    return event;
}

u32 GetFontaineEvent(void) {
    u32 event = 0;
    u32 rank = RANK;
    u32 dorm = SaveData.player.dorm;

    MEET(FONTAINE);
    if (event == 0) {
        if (dorm <= DORM_RA && rank == RANK_DROPOUT_BOY) event = EVENT_FONTAINE_IS_KIND;
        if (event == 0) {
            EVENT_BY_RANK(rank, EVENT_FONTAINE_DUEL);
        }
    }
    return event;
}

u32 GetSartyrEvent(void) {
    u32 event = 0;
    RANK_LOCAL

    MEET(SARTYR);
    if (event == 0) {
        if (SaveData.counters[COUNTER_SARTYR_MISSED].running == 1 &&
            SaveData.counters[COUNTER_SARTYR_MISSED].count == 0)
            event = EVENT_LONELY_SARTYR;
        if (event == 0) {
            EVENT_BY_HIGH_RANK(RANK, EVENT_SARTYR_DUEL);
        }
    }
    return event;
}

DEFINE_DUEL_TOP_RANK(Jasmine, JASMINE)
DEFINE_DUEL_TOP_RANK(Mindy, MINDY)

u32 GetBrierEvent(s32 room) {
    u32 event = 0;

    MEET(BRIER);
    if (event == 0) {
        if (GetDuelStatByType(CHARACTER_BRIER, DUEL_STAT_WINS) > 4 &&
            GetDuelStatByType(CHARACTER_BEAUREGARD, DUEL_STAT_WINS) > 4 &&
            room == ROOM_DUEL_ACADEMY_DUEL_ARENA && SaveData.period == PERIOD_NIGHT &&
            !GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) {
            if (!GetFlag(FLAG_COWARD_BROTHERS_GOT_SERIOUS)) event = EVENT_COWARD_BROTHERS;
            else if (RANDOM(3) == 0) event = EVENT_COWARD_BROTHERS;
        }
        if (event == 0) {
            EVENT_BY_HIGH_RANK(RANK, EVENT_BRIER_DUEL);
        }
    }
    return event;
}

DEFINE_MEET_OR_DUEL(Beauregard, BEAUREGARD, RANK_LOCAL, RANK, EVENT_BY_HIGH_RANK)
DEFINE_MEET_OR_DUEL(Dimitri, DIMITRI, RANK_LOCAL, RANK, EVENT_BY_HIGH_RANK)
DEFINE_MEET_OR_DUEL(Damon, DAMON, NO_RANK_LOCAL, RANK, EVENT_BY_HIGH_RANK)
DEFINE_MEET_OR_DUEL(Torrey, TORREY, NO_RANK_LOCAL, RANK, EVENT_BY_HIGH_RANK)
DEFINE_DUEL(Blair, BLAIR, NO_RANK_LOCAL, RANK)
DEFINE_MEET_OR_DUEL(Blair1, BLAIR_1, RANK_LOCAL, RANK, EVENT_BY_RANK)
DEFINE_MEET_OR_DUEL(Gerard, GERARD, RANK_LOCAL, RANK, EVENT_BY_RANK)
DEFINE_NO_VALUE(CronyA)
DEFINE_NO_VALUE(CronyB)

u32 GetShadowDuelistEvent(void) {
    return 0;
}

DEFINE_NO_VALUE(MysteryDuelist)
DEFINE_NO_VALUE(Character27)

u32 GetSheppardEvent(void) {
    u32 event = 0;

    if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1) {
        if (!GetFlag(FLAG_BEAT_SHEPPARD)) event = EVENT_SHEPPARD_DUEL;
        else event = EVENT_SHEPPARD_NAME_CHANGE;
    }
    if (event == 0) event = EVENT_SHEPPARD_SMALL_TALK;
    return event;
}

DEFINE_NO_VALUE(Dorothy)

u32 GetSadieEvent(u32 room) {
    u32 event = 0;

    if (room == ROOM_DUEL_ACADEMY_SHOP) event = EVENT_SADIE_IN_SHOP;
    return event;
}

DEFINE_NO_VALUE(Proctor)
