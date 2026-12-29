#include "global.h"
#include "event_ids.h"
#include "structs/Date.h"
#include "card_ids.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"
#include "structs/SaveData.h"

s32 GetDuelStatByType(u32 character, enum DuelStat kind);
s32 CountCardInMainDeck(u32 deck, u16 number);
s32 CardIdToNumber(u32 id);
u16 GetFlag(Flag16 flag);
void SetFlag(Flag16 flag);
void SetCounter(enum Counter counter, u32 count, u32 daily, u32 keep);
s32 Random(void);
s32 Mod(s32, s32);

#define IS_KNOWN(character) (SaveData.characters[character].present && SaveData.characters[character].met)

/* a planning function used up one of the free times */
#define PLANNED(call) ((left = (call)) != count)

/* plans the events of the next days whose conditions are met; returns 1 if it planned any. PlanFixedEvents has
   the ones with a date of the year. */
s32 PlanWeekEvents(void) {
    u16 free[FREE_TIME_COUNT];
    struct SaveDay event;
    struct Date date, date_2, date_3;
    u32 planned = 0;
    Rank32 rank = SaveData.player.rank;
    enum Dorm dorm = SaveData.player.dorm;
    u32 chazz_planned = 0;
    u32 chazz_leaves = 0;
    u16 count;
    u32 left, i, k, day, event_day, wins, script, last;
    enum Character character;

    ClearFreeTimes(free);
    day = SaveData.today - 2;
    day += WEEKDAY(SaveData.today);
    if (!FindSaveDay(day, 0)) {
        event.day = WEEKDAY(SaveData.today) + TODAY - 2;
        event.period = PERIOD_MORNING;
        event.character = 0;
        event.room = ROOM_DUEL_ACADEMY_SHOP;
        event.busy = BUSY_EVENT;
        event.kind = SCHEDULE_SHOP;
        event.unused_4_4 = 0;
        event.hidden = 1;
        event.event = 0;
        AddSaveDay(&event);
    }
    count = ListFreeTimes(free);
    if (!SaveData.characters[CHARACTER_BASTION].present && SaveData.today > 7) {
        SaveData.characters[CHARACTER_BASTION].present = 1;
        SaveData.rooms[ROOM_RA_YELLOW_DORM_FRONT_OF_DORM].open = 1;
    }
    if (!SaveData.characters[CHARACTER_CHAZZ].present && SaveData.today > 14 && !GetFlag(FLAG_CHAZZ_LEFT)) {
        SaveData.characters[CHARACTER_CHAZZ].present = 1;
    }
    if (!SaveData.characters[CHARACTER_FONTAINE].present && SaveData.today > 31) {
        SaveData.characters[CHARACTER_FONTAINE].present = 1;
    }
    if (!SaveData.characters[CHARACTER_SARTYR].present && SaveData.today > 61 && dorm == DORM_RA) {
        SaveData.characters[CHARACTER_SARTYR].present = 1;
    }
    if (SaveData.counters[COUNTER_DAYS_IN_SLIFER].count > 89u &&
        !SaveData.characters[CHARACTER_BLAIR_1].present && !SaveData.characters[CHARACTER_BLAIR].present &&
        SaveData.player.dorm == DORM_SLIFER) {
        SaveData.characters[CHARACTER_BLAIR_1].present = 1;
        SetCounter(COUNTER_BLAIR_1_ARRIVED, 30, 1, 1);
    }
    if (SaveData.counters[COUNTER_DAYS_IN_SLIFER].count > 119u &&
        !SaveData.characters[CHARACTER_GERARD].present && SaveData.player.dorm == DORM_SLIFER) {
        SaveData.characters[CHARACTER_GERARD].present = 1;
        SetCounter(COUNTER_GERARD_ARRIVED, 30, 1, 1);
    }
    if (RANK_AT_LEAST(SaveData.player.rank, RANK_PRINCE_OF_GAMES) && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1) {
        if (!SaveData.characters[CHARACTER_JASMINE].present) {
            SaveData.characters[CHARACTER_JASMINE].present = 1;
            SaveData.characters[CHARACTER_JASMINE].met = 1;
        }
        if (!SaveData.characters[CHARACTER_MINDY].present) {
            SaveData.characters[CHARACTER_MINDY].present = 1;
            SaveData.characters[CHARACTER_MINDY].met = 1;
        }
    } else {
        if (SaveData.characters[CHARACTER_JASMINE].present) {
            SaveData.characters[CHARACTER_JASMINE].present = 0;
            SaveData.characters[CHARACTER_JASMINE].met = 0;
        }
        if (SaveData.characters[CHARACTER_MINDY].present) {
            SaveData.characters[CHARACTER_MINDY].present = 0;
            SaveData.characters[CHARACTER_MINDY].met = 0;
        }
    }
    if (dorm == DORM_SLIFER && GetDuelStatByType(CHARACTER_JADEN, DUEL_STAT_WINS) > 4 &&
        GetDuelStatByType(CHARACTER_SYRUS, DUEL_STAT_WINS) > 9 && !GetFlag(FLAG_SAW_JADENS_NEW_HERO) &&
        count != 0) {
        SET_EVENT(event, CHARACTER_JADEN, ROOM_SLIFER_RED_DORM_JADENS_ROOM, EVENT_JADENS_NEW_HERO);
        if (PLANNED(PlanAtAnyTime(free, count, &event))) {
            count = left;
            planned = 1;
        }
    }
    if (dorm == DORM_SLIFER && RANK_AT_LEAST(SaveData.player.rank, RANK_SUPERIOR_DUELIST) &&
        GetFlag(FLAG_CHAZZ_IS_ANGRY) == 1 &&
        (!SaveData.counters[COUNTER_CHAZZ_ANGER_COOLDOWN].running ||
         SaveData.counters[COUNTER_CHAZZ_ANGER_COOLDOWN].count == 0) &&
        !GetFlag(FLAG_CHAZZ_LEFT) && count != 0) {
        SET_EVENT(event, CHARACTER_CHAZZ, ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM, EVENT_CHAZZ_AMBUSH);
        if (PLANNED(PlanAtAnyTime(free, count, &event))) {
            count = left;
            planned = 1;
            chazz_planned = 1;
        }
    }
    if (GetDuelStatByType(CHARACTER_TORREY, DUEL_STAT_DUELS) > 0 &&
        GetFlag(FLAG_CROWLER_HIRED_SHADOW_DUELIST) == 1 && !GetFlag(FLAG_BEAT_PSYCHO_TORREY) && count > 1 &&
        CountCardInMainDeck(SAVE_DECK, CardIdToNumber(CARD_JINZO)) != 0) {
        u16 *time;
        u32 first, second, i, k, done;

        first = second = FREE_TIME_INDEX_NONE;
        for (i = 0; i < count; i++) {
            if (FREE_PERIOD(free[i]) == PERIOD_NIGHT) {
                first = i;
                for (k = 0; k < count; k++) {
                    u32 day_2 = FREE_DAY(free[k]), period = FREE_PERIOD(free[k]);

                    if (day_2 == (free[first] & 0xFF) + 1 && period == PERIOD_NIGHT) {
                        second = k;
                        break;
                    }
                }
                if (second != FREE_TIME_INDEX_NONE) break;
                first = second;
            }
        }
        time = &free[first];
        i = FREE_DAY(*time);
        if (first != FREE_TIME_INDEX_NONE && second != FREE_TIME_INDEX_NONE) {
            event.day = i + TODAY;
            event.period = (u8)FREE_PERIOD(*time);
            SET_EVENT(event, CHARACTER_TORREY, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_OCCULT_TEST);
            if (AddSaveDay(&event) == 1) {
                count = RemoveFreeTime(free, first);
                if (first < second) second--;
                done = 1;
            } else done = 0;
            time = &free[second];
            event.day = FREE_DAY(*time) + TODAY;
            event.period = (u8)FREE_PERIOD(*time);
            SET_EVENT(event, CHARACTER_BASTION, ROOM_DUEL_ACADEMY_DUEL_ACADEMY, EVENT_PSYCHO_TORREY);
            if (done == 1 && AddSaveDay(&event) == 1) count = RemoveFreeTime(free, second);
        }
    }
    if (SaveData.characters[CHARACTER_JADEN].present && SaveData.characters[CHARACTER_SYRUS].present &&
        SaveData.characters[CHARACTER_CHUMLEY].present && SaveData.characters[CHARACTER_BLAIR].present &&
        SaveData.characters[CHARACTER_BASTION].present && SaveData.characters[CHARACTER_BRIER].present &&
        SaveData.characters[CHARACTER_BEAUREGARD].present && SaveData.characters[CHARACTER_DIMITRI].present &&
        SaveData.characters[CHARACTER_GERARD].met && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 &&
        !GetFlag(FLAG_GERARD_INTERVIEW_DONE) && count != 0) {
        event.character = CHARACTER_GERARD;
        switch (SaveData.player.dorm) {
            case DORM_SLIFER:
                event.room = ROOM_SLIFER_RED_DORM_YOUR_ROOM;
                break;
            case DORM_RA:
                event.room = ROOM_RA_YELLOW_DORM_YOUR_ROOM;
                break;
            case DORM_OBELISK:
                event.room = ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM;
                break;
        }
        event.busy = BUSY_EVENT;
        event.kind = SCHEDULE_EVENT;
        event.hidden = 1;
        event.event = EVENT_GERARD_INTERVIEW;
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            planned = 1;
        }
    }
    if ((SaveData.counters[COUNTER_AMBUSH_WINS_AGAINST_CHAZZ].count > 1u ||
         SaveData.counters[COUNTER_WINS_AGAINST_CHAZZ].count > 9u) &&
        !GetFlag(FLAG_CHAZZ_LEFT) && dorm <= DORM_RA && RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST) &&
        count != 0 && chazz_planned == 0 && !FindLastAppointment(TODAY, TODAY + 7, CHARACTER_CHAZZ)) {
        SET_EVENT(event, CHARACTER_CHAZZ, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_CHAZZ_LEAVES);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING))) {
            count = left;
            chazz_leaves = 1;
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_DAYS_SINCE_RA].running)
        if (SaveData.counters[COUNTER_DAYS_SINCE_RA].count == 0 && GetFlag(FLAG_BEAT_PSYCHO_TORREY) == 1 &&
            RANK_AT_LEAST(rank, RANK_SUPERIOR_DUELIST) && GetFlag(FLAG_HEARD_GHOST_VOICES) == 1 &&
            !GetFlag(FLAG_CARD_THIEF_CAUGHT) && count > 2) {
            u16 *time;
            u32 first, second, i, k, done;

            first = second = FREE_TIME_INDEX_NONE;
            for (i = 0; i < count; i++) {
                if (FREE_PERIOD(free[i]) == PERIOD_MORNING) {
                    first = i;
                    for (k = 0; k < count; k++) {
                        u32 day_2 = FREE_DAY(free[k]), period = FREE_PERIOD(free[k]);

                        if ((free[first] & 0xFF) == day_2 && period == PERIOD_NIGHT) {
                            second = k;
                            break;
                        }
                    }
                    if (second != FREE_TIME_INDEX_NONE) break;
                    first = second;
                }
            }
            time = &free[first];
            i = FREE_DAY(*time);
            if (first != FREE_TIME_INDEX_NONE && second != FREE_TIME_INDEX_NONE) {
                event.day = i + TODAY;
                event.period = (u8)FREE_PERIOD(*time);
                SET_EVENT(event, CHARACTER_BASTION, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_CARD_THIEF_NEWS);
                if (AddSaveDay(&event) == 1) {
                    count = RemoveFreeTime(free, first);
                    if (first < second) second--;
                    done = 1;
                } else done = 0;
                time = &free[second];
                event.day = FREE_DAY(*time) + TODAY;
                event.period = (u8)FREE_PERIOD(*time);
                SET_EVENT(event, CHARACTER_BASTION, ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL,
                          EVENT_CARD_THIEF_STAKEOUT);
                if (done == 1 && AddSaveDay(&event) == 1) count = RemoveFreeTime(free, second);
            }
            planned = 1;
        }
    if (SaveData.counters[COUNTER_DIMITRI_AFTER_MEETING].running == 1 &&
        SaveData.counters[COUNTER_DIMITRI_AFTER_MEETING].count == 0 && GetFlag(FLAG_DAMON_RETURNED) == 1 &&
        GetFlag(FLAG_SAW_ZANE_VS_SYRUS) == 1 && !GetFlag(FLAG_BEAT_YUGIS_DECK) && count != 0) {
        SET_EVENT(event, CHARACTER_DIMITRI, ROOM_DUEL_ACADEMY_DUEL_ACADEMY, EVENT_YUGIS_DECK);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            planned = 1;
        }
    }
    if (GetDuelStatByType(CHARACTER_DAMON, DUEL_STAT_WINS) > 4 && GetFlag(FLAG_CARD_THIEF_CAUGHT) == 1 &&
        !GetFlag(FLAG_DAMON_MISSING) && count != 0) {
        SetFlag(FLAG_DAMON_MISSING);
        SET_EVENT(event, 0, ROOM_DUEL_ACADEMY_SHOP, EVENT_DAMON_MISSING);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING))) {
            count = left;
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_DAMON_MISSING].running == 1 &&
        SaveData.counters[COUNTER_DAMON_MISSING].count == 0 && RANK_AT_LEAST(rank, RANK_SHREWD_DUELIST) &&
        !GetFlag(FLAG_DAMON_RETURNED) && count != 0) {
        SET_EVENT(event, CHARACTER_DAMON, ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM, EVENT_DAMON_FOUND);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            planned = 1;
        }
    }
    if (RANK_AT_LEAST(rank, RANK_FIERY_DUELIST) && dorm <= DORM_RA &&
        !GetFlag(FLAG_CROWLER_HIRED_SHADOW_DUELIST) && SaveData.characters[CHARACTER_CHAZZ].present &&
        chazz_leaves == 0 && count != 0) {
        wins = GetDuelStatByType(CHARACTER_ALEXIS, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_CHAZZ, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_ZANE, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_JASMINE, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_MINDY, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_DAMON, DUEL_STAT_WINS) +
               GetDuelStatByType(CHARACTER_TORREY, DUEL_STAT_WINS);
        if (wins > 9) {
            SET_EVENT(event, CHARACTER_SHADOW_DUELIST, ROOM_HARBOR_HARBOR, EVENT_CROWLERS_REVENGE);
            if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
                count = left;
                planned = 1;
            }
        }
    }
    event_day = GetEventDay(0, 10, 16);
    if (SaveData.today >= event_day && SaveData.today <= event_day + 30 && SaveData.duel_points <= 999 &&
        !GetFlag(FLAG_DUEL_POINTS_RUMOR_PLANNED) && !GetFlag(FLAG_HEARD_DUEL_POINTS)) {
        SET_EVENT(event, CHARACTER_BANNER, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_DUEL_POINTS_RUMOR);
        if (PLANNED(PlanAfter(free, count, event_day - SaveData.today, PERIOD_MORNING, &event))) {
            count = left;
            planned = 1;
            SetFlag(FLAG_DUEL_POINTS_RUMOR_PLANNED);
        }
    }
    event_day = GetEventDay(0, 11, 2);
    if (SaveData.today > event_day - 7 && SaveData.today <= event_day &&
        SaveData.characters[CHARACTER_CHAZZ].met && dorm == DORM_SLIFER &&
        RANK_BELOW(rank, RANK_AVERAGE_DUELIST) && !GetFlag(FLAG_HEARD_RAISE_YOUR_RANK) &&
        !GetFlag(FLAG_RAISE_YOUR_RANK_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_CHAZZ, ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM,
                  EVENT_RAISE_YOUR_RANK_RUMOR);
        if (PLANNED(PlanAfter(free, count, event_day - SaveData.today, PERIOD_AFTERNOON, &event))) {
            count = left;
            SetFlag(FLAG_RAISE_YOUR_RANK_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (rank >= RANK_CALM_DUELIST && RANK_AT_LEAST(rank, RANK_AVERAGE_DUELIST) && dorm == DORM_SLIFER &&
        !GetFlag(FLAG_HEARD_CHAZZ_LOSES_TEMPER) && !GetFlag(FLAG_CHAZZ_LOSES_TEMPER_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_CRONY_A, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_CHAZZ_LOSES_TEMPER_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanAfter(free, count, 0, PERIOD_AFTERNOON, &event))) {
            count = left;
            SetFlag(FLAG_CHAZZ_LOSES_TEMPER_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (GetFlag(FLAG_SAW_POWER_BOND) == 1 && dorm == DORM_OBELISK && !GetFlag(FLAG_HEARD_ZANE_REWARD) &&
        !GetFlag(FLAG_ZANE_REWARD_RUMOR_PLANNED) && !GetFlag(FLAG_BEAT_ZANE)) {
        SET_EVENT(event, CHARACTER_CROWLER, ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM, EVENT_ZANE_REWARD_RUMOR);
        left = PlanInPeriod(free, count, &event, PERIOD_MORNING);
        if (left == count) {
            event.room = ROOM_DUEL_ACADEMY_CLASSROOM;
            left = PlanAfter(free, count, 0, PERIOD_AFTERNOON, &event);
        }
        if (left != count) {
            count = left;
            SetFlag(FLAG_ZANE_REWARD_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_PROWLER_RUMOR].count == 0 && !GetFlag(FLAG_BEAT_OBELISK_QUEENS) &&
        !GetFlag(FLAG_PROWLER_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_JASMINE, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_PROWLER_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanAfter(free, count, 0, PERIOD_AFTERNOON, &event))) {
            count = left;
            SetFlag(FLAG_PROWLER_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.characters[CHARACTER_TORREY].met && GetFlag(FLAG_CROWLER_HIRED_SHADOW_DUELIST) == 1 &&
        !GetFlag(FLAG_PASSED_OCCULT_TEST) && !GetFlag(FLAG_HEARD_JINZO_CLUB) &&
        !GetFlag(FLAG_JINZO_CLUB_RUMOR_PLANNED) &&
        CountCardInMainDeck(SAVE_DECK, CardIdToNumber(CARD_JINZO)) == 0) {
        SET_EVENT(event, CHARACTER_MINDY, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_JINZO_CLUB_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanAfter(free, count, 0, PERIOD_MORNING, &event))) {
            count = left;
            SetFlag(FLAG_JINZO_CLUB_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_AMBUSH_WINS_AGAINST_CHAZZ].count != 0 &&
        GetDuelStatByType(CHARACTER_CHAZZ, DUEL_STAT_WINS) > 4 && !GetFlag(FLAG_HEARD_CHAZZ_KEEPS_LOSING) &&
        !GetFlag(FLAG_CHAZZ_KEEPS_LOSING_RUMOR_PLANNED) && !GetFlag(FLAG_CHAZZ_LEFT) && chazz_leaves == 0) {
        SET_EVENT(event, CHARACTER_CRONY_B, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_CHAZZ_KEEPS_LOSING_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            SetFlag(FLAG_CHAZZ_KEEPS_LOSING_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.today > 49 && !GetFlag(FLAG_HEARD_SCHOOL_REPRESENTATIVE) &&
        !GetFlag(FLAG_SCHOOL_REPRESENTATIVE_RUMOR_PLANNED)) {
        enum Room room;

        event.character = CHARACTER_JADEN;
        room = ROOM_DUEL_ACADEMY_CLASSROOM;
        if (dorm == DORM_SLIFER) room = ROOM_SLIFER_RED_DORM_CAFETERIA;
        event.room = room;
        event.busy = BUSY_EVENT;
        event.kind = SCHEDULE_EVENT;
        event.hidden = 1;
        event.event = EVENT_SCHOOL_REPRESENTATIVE_RUMOR;
        left = PlanInPeriod(free, count, &event, PERIOD_MORNING);
        if (left == count) {
            left = PlanInPeriod(free, count, &event, PERIOD_NIGHT);
            if (left == count) {
                event.room = ROOM_DUEL_ACADEMY_CLASSROOM;
                left = PlanInPeriod(free, count, &event, PERIOD_AFTERNOON);
            }
        }
        if (left != count) {
            count = left;
            SetFlag(FLAG_SCHOOL_REPRESENTATIVE_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_CHAZZ_AWAY].running && SaveData.counters[COUNTER_CHAZZ_AWAY].count <= 13u &&
        !GetFlag(FLAG_HEARD_RIVAL_SCHOOL) && !GetFlag(FLAG_RIVAL_SCHOOL_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_JASMINE, ROOM_DUEL_ACADEMY_GYM, EVENT_RIVAL_SCHOOL_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            SetFlag(FLAG_RIVAL_SCHOOL_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_DAYS_SINCE_RA].running &&
        SaveData.counters[COUNTER_DAYS_SINCE_RA].count <= 9u && !GetFlag(FLAG_CARD_THIEF_CAUGHT) &&
        !GetFlag(FLAG_HEARD_CARD_THIEF) && !GetFlag(FLAG_CARD_THIEF_RUMOR_PLANNED)) {
        if (RANK_BELOW(rank, RANK_SUPERIOR_DUELIST)) {
            SET_EVENT(event, CHARACTER_JADEN, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_CARD_THIEF_RUMOR);
            if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
                PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
                PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
                count = left;
                SetFlag(FLAG_CARD_THIEF_RUMOR_PLANNED);
                planned = 1;
            }
        } else {
            SetFlag(FLAG_HEARD_CARD_THIEF);
            SetFlag(FLAG_CARD_THIEF_RUMOR_PLANNED);
        }
    }
    if (SaveData.counters[COUNTER_DIMITRI_AFTER_MEETING].running &&
        SaveData.counters[COUNTER_DIMITRI_AFTER_MEETING].count <= 9u && !GetFlag(FLAG_BEAT_YUGIS_DECK) &&
        !GetFlag(FLAG_HEARD_YUGI_DECK_EXHIBIT) && !GetFlag(FLAG_YUGI_DECK_EXHIBIT_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_DIMITRI, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_YUGI_DECK_EXHIBIT_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            SetFlag(FLAG_YUGI_DECK_EXHIBIT_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (GetFlag(FLAG_CARD_THIEF_CAUGHT) == 1 && !GetFlag(FLAG_DAMON_RETURNED) &&
        !GetFlag(FLAG_HEARD_DAMON_FLEES) && !GetFlag(FLAG_DAMON_FLEES_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_ALEXIS, ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM,
                  EVENT_DAMON_FLEES_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING))) {
            count = left;
            SetFlag(FLAG_DAMON_FLEES_RUMOR_PLANNED);
            planned = 1;
        }
    }
    DaysToDate(SaveData.today, &date);
    if (date.month == 12 && (date.day >= 5 && date.day <= 11) && !GetFlag(FLAG_HEARD_CHRISTMAS) &&
        !GetFlag(FLAG_CHRISTMAS_RUMOR_PLANNED)) {
        event.room = ROOM_DUEL_ACADEMY_CLASSROOM;
        event.busy = BUSY_EVENT;
        event.kind = SCHEDULE_EVENT;
        event.hidden = 1;
        switch (SaveData.player.dorm) {
            case DORM_SLIFER:
                event.character = CHARACTER_JADEN;
                event.event = EVENT_CHRISTMAS_RUMOR_SLIFER;
                break;
            case DORM_RA:
                event.character = CHARACTER_BASTION;
                event.event = EVENT_CHRISTMAS_RUMOR_RA;
                break;
            case DORM_OBELISK:
                event.character = CHARACTER_ZANE;
                event.event = EVENT_CHRISTMAS_RUMOR_OBELISK;
                break;
        }
        for (i = 0; i < count; i++)
            if (FREE_DAY(free[i]) == 2) break;
        if (i != count) {
            u16 *time = &free[i];

            event.day = FREE_DAY(*time) + TODAY;
            event.period = (u8)FREE_PERIOD(*time);
            if (AddSaveDay(&event) == 1) {
                count = RemoveFreeTime(free, i);
                SetFlag(FLAG_CHRISTMAS_RUMOR_PLANNED);
                planned = 1;
            }
        }
    }
    DaysToDate(SaveData.today, &date_2);
    if (date_2.month == 1 && (date_2.day >= 25 && date_2.day <= 31) && !GetFlag(FLAG_HEARD_VALENTINE) &&
        !GetFlag(FLAG_VALENTINE_RUMOR_PLANNED)) {
        event.room = ROOM_DUEL_ACADEMY_CLASSROOM;
        event.busy = BUSY_EVENT;
        event.kind = SCHEDULE_EVENT;
        event.hidden = 1;
        switch (SaveData.player.dorm) {
            case DORM_SLIFER:
                event.character = CHARACTER_CHUMLEY;
                event.event = EVENT_VALENTINE_RUMOR_SLIFER;
                break;
            case DORM_RA:
                event.character = CHARACTER_BASTION;
                event.event = EVENT_VALENTINE_RUMOR_RA;
                break;
            case DORM_OBELISK:
                event.character = CHARACTER_JASMINE;
                event.event = EVENT_VALENTINE_RUMOR_OBELISK;
                break;
        }
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            SetFlag(FLAG_VALENTINE_RUMOR_PLANNED);
            planned = 1;
        }
    }
    DaysToDate(SaveData.today, &date_3);
    if (date_3.month == 2 && (date_3.day >= 25 && date_3.day <= 31) &&
        GetFlag(FLAG_WON_VALENTINE_TOURNAMENT) == 1 &&
        (!GetFlag(FLAG_CHAZZ_LEFT) || GetFlag(FLAG_CHAZZ_CAME_BACK) == 1) &&
        !GetFlag(FLAG_REVERSE_VALENTINE_RUMOR_PLANNED)) {
        SET_EVENT(event, CHARACTER_CHAZZ, ROOM_DUEL_ACADEMY_CLASSROOM, EVENT_REVERSE_VALENTINE_RUMOR);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_MORNING)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON)) ||
            PLANNED(PlanInPeriod(free, count, &event, PERIOD_NIGHT))) {
            count = left;
            SetFlag(FLAG_REVERSE_VALENTINE_RUMOR_PLANNED);
            planned = 1;
        }
    }
    if (SaveData.counters[COUNTER_NEXT_SMALL_TALK].count == 0 && (Random() & 1) == 0) {
        SET_EVENT(event, CHARACTER_BASTION, ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL, EVENT_WAY_HOME);
        if (PLANNED(PlanInPeriod(free, count, &event, PERIOD_AFTERNOON))) {
            count = left;
            planned = 1;
            SaveData.counters[COUNTER_NEXT_SMALL_TALK].count = 15;
            SaveData.counters[COUNTER_NEXT_SMALL_TALK].running = 1;
            SaveData.counters[COUNTER_NEXT_SMALL_TALK].daily = 1;
        }
    }
    /* small talk, if there is nothing else in the next days; `left` goes through them, `event_day` counts the tries */
    left = 1;
    event_day = 0;
    while (left <= (SaveData.day_count & DAY_COUNT_MASK)) {
        u32 planned_day = SaveData.days[left].day;
        enum ScheduleKind kind = SaveData.days[left].kind;
        Period32 period = SaveData.days[left].period;

        left++;
        if (planned_day < TODAY) continue;
        if (planned_day > TODAY + 4) continue;
        if (period != 3 && kind != SCHEDULE_SHOP && kind != SCHEDULE_ALLOWANCE && kind != SCHEDULE_NEW_PACK &&
            kind != SCHEDULE_CARD_LIMITS && kind != SCHEDULE_EXAM)
            return planned;
    }
    if (event_day == 0 && SaveData.today > 6) {
        do {
            script = 0;
            character = Mod(Random(), CHARACTER_COUNT);
            event_day++;
            switch (character) {
                case CHARACTER_JADEN:
                    script = EVENT_JADEN_SMALL_TALK;
                    break;
                case CHARACTER_SYRUS:
                    if (IS_KNOWN(CHARACTER_SYRUS)) script = EVENT_SYRUS_SMALL_TALK;
                    break;
                case CHARACTER_CHUMLEY:
                    script = EVENT_CHUMLEY_SMALL_TALK;
                    break;
                case CHARACTER_BASTION:
                    if (IS_KNOWN(CHARACTER_BASTION)) script = EVENT_BASTION_SMALL_TALK;
                    break;
                case CHARACTER_ALEXIS:
                    script = EVENT_ALEXIS_SMALL_TALK;
                    break;
                case CHARACTER_CHAZZ:
                    if (IS_KNOWN(CHARACTER_CHAZZ)) script = EVENT_CHAZZ_SMALL_TALK;
                    break;
                case CHARACTER_ZANE:
                    if (IS_KNOWN(CHARACTER_ZANE)) script = EVENT_ZANE_SMALL_TALK;
                    break;
                case CHARACTER_CROWLER:
                    script = EVENT_CROWLER_SMALL_TALK;
                    break;
                case CHARACTER_BANNER:
                    script = EVENT_BANNER_SMALL_TALK;
                    break;
                case CHARACTER_FONTAINE:
                    if (IS_KNOWN(CHARACTER_FONTAINE)) script = EVENT_FONTAINE_SMALL_TALK;
                    break;
                case CHARACTER_SARTYR:
                    if (IS_KNOWN(CHARACTER_SARTYR)) script = EVENT_SARTYR_SMALL_TALK;
                    break;
                case CHARACTER_JASMINE:
                    if (SaveData.characters[CHARACTER_JASMINE].met) script = EVENT_JASMINE_SMALL_TALK;
                    break;
                case CHARACTER_MINDY:
                    if (SaveData.characters[CHARACTER_MINDY].met) script = EVENT_MINDY_SMALL_TALK;
                    break;
                case CHARACTER_BRIER:
                    if (IS_KNOWN(CHARACTER_BRIER)) script = EVENT_BRIER_SMALL_TALK;
                    break;
                case CHARACTER_BEAUREGARD:
                    if (IS_KNOWN(CHARACTER_BEAUREGARD)) script = EVENT_BEAUREGARD_SMALL_TALK;
                    break;
                case CHARACTER_DIMITRI:
                    if (IS_KNOWN(CHARACTER_DIMITRI)) script = EVENT_DIMITRI_SMALL_TALK;
                    break;
                case CHARACTER_DAMON:
                    if (IS_KNOWN(CHARACTER_DAMON)) script = EVENT_DAMON_SMALL_TALK;
                    break;
                case CHARACTER_TORREY:
                    if (IS_KNOWN(CHARACTER_TORREY)) script = EVENT_TORREY_SMALL_TALK;
                    break;
                case CHARACTER_BLAIR:
                    if (IS_KNOWN(CHARACTER_BLAIR)) script = EVENT_BLAIR_SMALL_TALK;
                    break;
                case CHARACTER_BLAIR_1:
                    if (IS_KNOWN(CHARACTER_BLAIR_1)) script = EVENT_BLAIR_1_SMALL_TALK;
                    break;
                case CHARACTER_GERARD:
                    if (IS_KNOWN(CHARACTER_GERARD)) script = EVENT_GERARD_SMALL_TALK;
                    break;
                case CHARACTER_CRONY_A:
                    if (SaveData.player.dorm == DORM_OBELISK) script = EVENT_CRONY_A_SMALL_TALK;
                    break;
                case CHARACTER_CRONY_B:
                    if (SaveData.player.dorm == DORM_OBELISK) script = EVENT_CRONY_B_SMALL_TALK;
                    break;
                case CHARACTER_SHEPPARD:
                    script = EVENT_SHEPPARD_SMALL_TALK;
                    break;
                case CHARACTER_DOROTHY:
                    script = EVENT_DOROTHY_SMALL_TALK;
                    break;
                case CHARACTER_SADIE:
                    script = EVENT_SADIE_SMALL_TALK;
                    break;
                default:
                    script = 0;
                    break;
            }
            if (script != 0) {
                SET_EVENT(event, character, ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL, script);
                if (PLANNED(PlanOnFreeDay(free, count, &event))) {
                    count = left;
                    planned = 1;
                    break;
                }
            }
        } while (event_day < 300);
    }
    return planned;
}
