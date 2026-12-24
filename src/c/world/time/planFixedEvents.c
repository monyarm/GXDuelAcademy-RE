#include "global.h"
#include "event_ids.h"
#include "structs/Date.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"

s32 GetNthWeekdayOfMonth(u32 year, u32 month, u32 n, u32 weekday);
s32 GetFourthFriday(u32 year, u32 month);
s32 GetNextDate(u32 month, u32 day);
s32 MoveEventEarlier(u32 day, u32 period);
void UpdateHeadChecksum(void);
u16 GetFlag(u16 flag);
void SetFlag(u16 flag);
void ClearFlag(u16 flag);

/* the calendar holds the year from today on */
#define DAYS_UNTIL(date)  ((date) - SaveData.today)
#define IN_CALENDAR(date) (DAYS_UNTIL(date) <= 366u)

/* once: the event `plan` on a day counted from the start of the game */
#define PLAN_DAY(date, flag)                     \
    if (!GetFlag(flag) && IN_CALENDAR(date)) {   \
        plan.day = (date) + 64 - SaveData.today; \
        AddSaveDay(&plan);                       \
        SetFlag(flag);                           \
    }

/* the event `plan` but for its day; the three differ in the order of the last fields */
#define SET_PLAN(period_, room_, unk_3_4_, kind_, character_, script_) \
    plan.period = period_;                                             \
    plan.room = room_;                                                 \
    plan.unk_3_4 = unk_3_4_;                                           \
    plan.kind = kind_;                                                 \
    plan.character = character_;                                       \
    plan.event = script_;                                              \
    plan.unk_4_4 = 0;                                                  \
    plan.unk_6_0 = 0
#define SET_CHAZZ_PLAN(period_, room_, character_, script_) \
    plan.period = period_;                                  \
    plan.room = room_;                                      \
    plan.unk_3_4 = 7;                                       \
    plan.kind = SCHEDULE_EVENT;                             \
    plan.character = character_;                            \
    plan.event = script_;                                   \
    plan.unk_6_0 = 1;                                       \
    plan.unk_4_4 = 0
#define SET_SCHOOL_PLAN(period_, room_, kind_, unk_6_0_, character_, script_) \
    plan.period = period_;                                                    \
    plan.room = room_;                                                        \
    plan.unk_3_4 = 7;                                                         \
    plan.kind = kind_;                                                        \
    plan.unk_4_4 = 0;                                                         \
    plan.unk_6_0 = unk_6_0_;                                                  \
    plan.character = character_;                                              \
    plan.event = script_

/* those that have come within a year; returns 1 if it planned any but the regular ones */
s32 PlanFixedEvents(void) {
    struct SaveDay plan;
    struct Date today;
    s32 planned = 0;
    u32 year, month, date, day, period, days, ahead;

    year = SaveData.counters[COUNTER_ALLOWANCE_YEAR].count;
    month = SaveData.counters[COUNTER_ALLOWANCE_MONTH].count;
    while (date = GetNthWeekdayOfMonth(year, month, 1, 1), IN_CALENDAR(date)) {
        plan.day = DAYS_UNTIL(date) + 64;
        SET_SCHOOL_PLAN(PERIOD_AFTERNOON, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_CLASS, 0, CHARACTER_BANNER,
                        EVENT_ALLOWANCE);
        AddSaveDay(&plan);
        month++;
        if (month > 12) {
            year++;
            month = 1;
        }
    }
    SaveData.counters[COUNTER_ALLOWANCE_YEAR].count = year;
    SaveData.counters[COUNTER_ALLOWANCE_MONTH].count = month;
    UpdateHeadChecksum();

    SET_PLAN(3, ROOM_DUEL_ACADEMY_SHOP, 0, SCHEDULE_SHOP_DAY, 0, 0);
    PLAN_DAY(23, FLAG_FIXED_DATE_1_PLANNED);
    PLAN_DAY(51, FLAG_FIXED_DATE_2_PLANNED);
    PLAN_DAY(114, FLAG_FIXED_DATE_3_PLANNED);
    PLAN_DAY(142, FLAG_FIXED_DATE_4_PLANNED);
    PLAN_DAY(170, FLAG_FIXED_DATE_5_PLANNED);
    PLAN_DAY(205, FLAG_FIXED_DATE_6_PLANNED);
    PLAN_DAY(233, FLAG_FIXED_DATE_7_PLANNED);
    PLAN_DAY(261, FLAG_FIXED_DATE_8_PLANNED);

    SET_PLAN(3, ROOM_DUEL_ACADEMY_CLASSROOM, 0, SCHEDULE_OCTOBER_DAY, CHARACTER_CHUMLEY, 0);
    year = SaveData.counters[COUNTER_OCTOBER_DAY_YEAR].count;
    while (date = GetNthWeekdayOfMonth(year, 10, 1, 1), IN_CALENDAR(date)) {
        plan.day = DAYS_UNTIL(date) + 64;
        AddSaveDay(&plan);
        year++;
    }
    SaveData.counters[COUNTER_OCTOBER_DAY_YEAR].count = year;
    UpdateHeadChecksum();

    if (!GetFlag(FLAG_FESTIVAL_PLANNED)) {
        s32 left;

        /* a bug of the original: DaysToDate was meant, this one wants pointers to the month and day too */
        ((void (*)(u32, struct Date *))DaysToYearMonthDay)(SaveData.today, &today);
        left = GetNthWeekdayOfMonth(today.year + 1, 11, 3, 5) - SaveData.today;
        if ((u32)left <= 366) {
            plan.day = left + 64;
            SET_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_DUEL_ARENA, 7, SCHEDULE_EVENT, CHARACTER_SHEPPARD,
                     EVENT_FESTIVAL);
            AddSaveDay(&plan);
            SetFlag(FLAG_FESTIVAL_PLANNED);
            planned = 1;
        }
    }
    if (!GetFlag(FLAG_CHRISTMAS_PLANNED)) {
        days = DAYS_UNTIL(GetNextDate(12, 25));
        if (days <= 366) {
            plan.day = days + 64;
            plan.period = PERIOD_AFTERNOON;
            plan.unk_3_4 = 7;
            plan.kind = SCHEDULE_EVENT;
            plan.room = 0;
            plan.character = 0;
            plan.event = EVENT_CHRISTMAS;
            plan.unk_4_4 = 0;
            plan.unk_6_0 = 0;
            AddSaveDay(&plan);
            SetFlag(FLAG_CHRISTMAS_PLANNED);
            planned = 1;
        }
    }
    if (!GetFlag(FLAG_NEW_YEAR_PLANNED)) {
        days = DAYS_UNTIL(GetNextDate(1, 1));
        if (days <= 366) {
            plan.day = days + 64;
            SET_PLAN(PERIOD_MORNING, 0, 7, SCHEDULE_EVENT, CHARACTER_JADEN, EVENT_NEW_YEAR);
            AddSaveDay(&plan);
            SetFlag(FLAG_NEW_YEAR_PLANNED);
            planned = 1;
        }
    }
    if (!GetFlag(FLAG_VALENTINE_PLANNED)) {
        day = GetNextDate(2, 14);
        if (IN_CALENDAR(day)) {
            MoveEventEarlier(day, PERIOD_MORNING);
            plan.day = DAYS_UNTIL(day) + 64;
            SET_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_DUEL_ARENA, 7, SCHEDULE_EVENT, CHARACTER_ALEXIS,
                     EVENT_VALENTINE_SIGNUP);
            AddSaveDay(&plan);
            SetFlag(FLAG_VALENTINE_PLANNED);
            planned = 1;
        }
    }
    if (!GetFlag(FLAG_REVERSE_VALENTINE_PLANNED)) {
        day = GetNextDate(3, 14);
        if (IN_CALENDAR(day)) {
            MoveEventEarlier(day, PERIOD_MORNING);
            plan.day = DAYS_UNTIL(day) + 64;
            SET_PLAN(PERIOD_MORNING, 0, 7, SCHEDULE_EVENT, CHARACTER_ALEXIS, EVENT_REVERSE_VALENTINE);
            AddSaveDay(&plan);
            SetFlag(FLAG_REVERSE_VALENTINE_PLANNED);
            planned = 1;
        }
    }
    if (GetFlag(FLAG_CHAZZ_LEFT) == 1 && GetFlag(FLAG_CHAZZ_RETURN_PENDING) == 1) {
        /* Chazz comes back: at the first free time from so many days on, but not on a Saturday */
        ahead = 21;
        for (;;) {
            if ((SaveData.today + ahead) % 7 == 6) ahead += 2;
            if (FindSaveDay(SaveData.today + ahead, PERIOD_MORNING)) {
                ahead++;
                continue;
            }
            break;
        }
        plan.day = ahead + 64;
        SET_CHAZZ_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, CHARACTER_SHEPPARD, EVENT_CHAZZ_RETURNS);
        AddSaveDay(&plan);
        ahead = 15;
        for (;;) {
            if ((SaveData.today + ahead) % 7 == 6) ahead += 2;
            if (FindSaveDay(SaveData.today + ahead, PERIOD_NIGHT)) {
                ahead++;
                if ((SaveData.today + ahead) % 7 == 6) ahead += 2;
                continue;
            }
            break;
        }
        plan.day = ahead + 64;
        SET_CHAZZ_PLAN(PERIOD_NIGHT, ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY, CHARACTER_SHADOW_DUELIST,
                       EVENT_CRONIES_ASK_FOR_HELP);
        AddSaveDay(&plan);
        ahead = 3;
        for (;;) {
            period = PERIOD_MORNING;
            if ((SaveData.today + ahead) % 7 == 6) ahead += 2;
            for (; period <= PERIOD_NIGHT; period++) {
                if (!FindSaveDay(SaveData.today + ahead, period)) {
                    plan.day = ahead + 64;
                    SET_CHAZZ_PLAN(period, ROOM_DUEL_ACADEMY_CLASSROOM, CHARACTER_JASMINE,
                                   EVENT_CHAZZ_DROPPED_OUT_RUMOR);
                    AddSaveDay(&plan);
                    break;
                }
            }
            if (period == 3) {
                ahead++;
                continue;
            }
            break;
        }
        ClearFlag(FLAG_CHAZZ_RETURN_PENDING);
        planned = 1;
    }

    /* the exams: announced a week before, written in the morning, a free afternoon, the results */
    year = SaveData.counters[COUNTER_EXAM_YEAR].count;
    month = SaveData.counters[COUNTER_EXAM_MONTH].count;
    while (date = GetFourthFriday(year, month), IN_CALENDAR(date)) {
        for (day = date - 8;;) {
            if (FindSaveDay(day, PERIOD_MORNING)) {
                day--;
                continue;
            }
            break;
        }
        plan.day = DAYS_UNTIL(day) + 64;
        SET_SCHOOL_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_EVENT, 1, CHARACTER_CROWLER,
                        EVENT_EXAM_ANNOUNCEMENT);
        AddSaveDay(&plan);
        plan.day = DAYS_UNTIL(date) + 64;
        SET_SCHOOL_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_EVENT_ALT, 0, CHARACTER_BANNER,
                        EVENT_WRITTEN_EXAM);
        AddSaveDay(&plan);
        plan.period = PERIOD_AFTERNOON;
        plan.room = ROOM_DUEL_ACADEMY_TEST_ROOM;
        plan.character = CHARACTER_CHUMLEY;
        plan.event = EVENT_PRACTICAL_EXAM;
        AddSaveDay(&plan);
        plan.period = PERIOD_NIGHT;
        plan.room = ROOM_DUEL_ACADEMY_TEST_ROOM;
        plan.character = CHARACTER_CHUMLEY;
        plan.event = EVENT_EXAM_RESULTS;
        AddSaveDay(&plan);
        if (year == 0 && month == 10) {
            plan.day = DAYS_UNTIL(date) + 56;
            SET_SCHOOL_PLAN(PERIOD_AFTERNOON, ROOM_SLIFER_RED_DORM_JADENS_ROOM, SCHEDULE_EVENT, 1,
                            CHARACTER_SYRUS, EVENT_TIMED_DUELS_RUMOR);
            AddSaveDay(&plan);
        }
        month++;
        if (month == 8) month = 9;
        else if (month == 12) {
            year++;
            month = 1;
        }
    }
    SaveData.counters[COUNTER_EXAM_YEAR].count = year;
    SaveData.counters[COUNTER_EXAM_MONTH].count = month;
    UpdateHeadChecksum();
    return planned;
}
