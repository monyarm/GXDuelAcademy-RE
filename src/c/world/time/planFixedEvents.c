#include "global.h"
#include "packs.h"
#include "yearly_events.h"
#include "event_ids.h"
#include "structs/Date.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"

s32 GetNthWeekdayOfMonth(u32 year, u32 month, u32 n, enum Weekday weekday);
s32 GetFourthFriday(u32 year, u32 month);
s32 GetNextDate(u32 month, u32 day);
s32 MoveEventEarlier(u32 day, u32 period);
void UpdateHeadChecksum(void);
u16 GetFlag(Flag16 flag);
void SetFlag(Flag16 flag);
void ClearFlag(Flag16 flag);

/* the calendar holds the year from today on */
#define DAYS_UNTIL(date)  ((date) - SaveData.today)
#define IN_CALENDAR(date) (DAYS_UNTIL(date) <= 366u)

/* once: the event `plan` on a day counted from the start of the game */
#define PLAN_DAY(date, flag)                        \
    if (!GetFlag(flag) && IN_CALENDAR(date)) {      \
        plan.day = (date) + TODAY - SaveData.today; \
        AddSaveDay(&plan);                          \
        SetFlag(flag);                              \
    }

/* the event `plan` but for its day; the three differ in the order of the last fields */
#define SET_PLAN(period_, room_, busy_, kind_, character_, script_) \
    plan.period = period_;                                          \
    plan.room = room_;                                              \
    plan.busy = busy_;                                              \
    plan.kind = kind_;                                              \
    plan.character = character_;                                    \
    plan.event = script_;                                           \
    plan.unused_4_4 = 0;                                            \
    plan.hidden = 0
#define SET_CHAZZ_PLAN(period_, room_, character_, script_) \
    plan.period = period_;                                  \
    plan.room = room_;                                      \
    plan.busy = BUSY_EVENT;                                 \
    plan.kind = SCHEDULE_EVENT;                             \
    plan.character = character_;                            \
    plan.event = script_;                                   \
    plan.hidden = 1;                                        \
    plan.unused_4_4 = 0
#define SET_SCHOOL_PLAN(period_, room_, kind_, hidden_, character_, script_) \
    plan.period = period_;                                                   \
    plan.room = room_;                                                       \
    plan.busy = BUSY_EVENT;                                                  \
    plan.kind = kind_;                                                       \
    plan.unused_4_4 = 0;                                                     \
    plan.hidden = hidden_;                                                   \
    plan.character = character_;                                             \
    plan.event = script_

/* the events of every year (yearly_events.h, from calendar.json) */
#define ADD_YEARLY_EVENT(flag) \
    AddSaveDay(&plan);         \
    SetFlag(flag);             \
    planned = 1
#define PLAN_NTH_WEEKDAY(month_, n_, weekday_, period_, room_, character_, event_, flag)                    \
    if (!GetFlag(flag)) {                                                                                   \
        s32 left;                                                                                           \
                                                                                                            \
        /* a bug of the original: DaysToDate was meant, this one wants pointers to the month and day too */ \
        ((void (*)(u32, struct Date *))DaysToYearMonthDay)(SaveData.today, &today);                         \
        left = GetNthWeekdayOfMonth(today.year + 1, month_, n_, weekday_) - SaveData.today;                 \
        if ((u32)left <= 366) {                                                                             \
            plan.day = left + TODAY;                                                                        \
            SET_PLAN(period_, room_, BUSY_EVENT, SCHEDULE_EVENT, character_, event_);                       \
            ADD_YEARLY_EVENT(flag);                                                                         \
        }                                                                                                   \
    }
#define PLAN_DATE(month_, day_, period_, room_, character_, event_, flag)             \
    if (!GetFlag(flag)) {                                                             \
        days = DAYS_UNTIL(GetNextDate(month_, day_));                                 \
        if (days <= 366) {                                                            \
            plan.day = days + TODAY;                                                  \
            SET_PLAN(period_, room_, BUSY_EVENT, SCHEDULE_EVENT, character_, event_); \
            ADD_YEARLY_EVENT(flag);                                                   \
        }                                                                             \
    }
/* without a character: the same fields in another order */
#define PLAN_DATE_ALONE(month_, day_, period_, room_, character_, event_, flag) \
    if (!GetFlag(flag)) {                                                       \
        days = DAYS_UNTIL(GetNextDate(month_, day_));                           \
        if (days <= 366) {                                                      \
            plan.day = days + TODAY;                                            \
            plan.period = period_;                                              \
            plan.busy = BUSY_EVENT;                                             \
            plan.kind = SCHEDULE_EVENT;                                         \
            plan.room = room_;                                                  \
            plan.character = character_;                                        \
            plan.event = event_;                                                \
            plan.unused_4_4 = 0;                                                \
            plan.hidden = 0;                                                    \
            ADD_YEARLY_EVENT(flag);                                             \
        }                                                                       \
    }
/* what already stands on that day moves to an earlier one */
#define PLAN_DATE_MOVING_OTHERS(month_, day_, period_, room_, character_, event_, flag) \
    if (!GetFlag(flag)) {                                                               \
        day = GetNextDate(month_, day_);                                                \
        if (IN_CALENDAR(day)) {                                                         \
            MoveEventEarlier(day, period_);                                             \
            plan.day = DAYS_UNTIL(day) + TODAY;                                         \
            SET_PLAN(period_, room_, BUSY_EVENT, SCHEDULE_EVENT, character_, event_);   \
            ADD_YEARLY_EVENT(flag);                                                     \
        }                                                                               \
    }

/* those that have come within a year; returns 1 if it planned any but the regular ones */
s32 PlanFixedEvents(void) {
    struct SaveDay plan;
    struct Date today;
    s32 planned = 0;
    u32 year, month, date, day, days, ahead;
    Period32 period;

    year = SaveData.counters[COUNTER_ALLOWANCE_YEAR].count;
    month = SaveData.counters[COUNTER_ALLOWANCE_MONTH].count;
    while (date = GetNthWeekdayOfMonth(year, month, 1, MONDAY), IN_CALENDAR(date)) {
        plan.day = DAYS_UNTIL(date) + TODAY;
        SET_SCHOOL_PLAN(PERIOD_AFTERNOON, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_ALLOWANCE, 0,
                        CHARACTER_BANNER, EVENT_ALLOWANCE);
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

    SET_PLAN(3, ROOM_DUEL_ACADEMY_SHOP, 0, SCHEDULE_NEW_PACK, 0, 0);
    PLAN_NEW_PACK_DAYS
    PLAN_DAY(261, FLAG_NEW_PACKS_JUNE_PLANNED); /* June 19: all the others (IsBasicPackForSale) */

    SET_PLAN(3, ROOM_DUEL_ACADEMY_CLASSROOM, 0, SCHEDULE_CARD_LIMITS, CHARACTER_CHUMLEY, 0);
    year = SaveData.counters[COUNTER_CARD_LIMITS_YEAR].count;
    while (date = GetNthWeekdayOfMonth(year, 10, 1, MONDAY), IN_CALENDAR(date)) {
        plan.day = DAYS_UNTIL(date) + TODAY;
        AddSaveDay(&plan);
        year++;
    }
    SaveData.counters[COUNTER_CARD_LIMITS_YEAR].count = year;
    UpdateHeadChecksum();

    PLAN_YEARLY_EVENTS
    if (GetFlag(FLAG_CHAZZ_LEFT) == 1 && GetFlag(FLAG_CHAZZ_RETURN_PENDING) == 1) {
        /* Chazz comes back: at the first free time from so many days on, but not on a Saturday */
        ahead = 21;
        for (;;) {
            if (WEEKDAY(SaveData.today + ahead) == SATURDAY) ahead += 2;
            if (FindSaveDay(SaveData.today + ahead, PERIOD_MORNING)) {
                ahead++;
                continue;
            }
            break;
        }
        plan.day = ahead + TODAY;
        SET_CHAZZ_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, CHARACTER_SHEPPARD, EVENT_CHAZZ_RETURNS);
        AddSaveDay(&plan);
        ahead = 15;
        for (;;) {
            if (WEEKDAY(SaveData.today + ahead) == SATURDAY) ahead += 2;
            if (FindSaveDay(SaveData.today + ahead, PERIOD_NIGHT)) {
                ahead++;
                if (WEEKDAY(SaveData.today + ahead) == SATURDAY) ahead += 2;
                continue;
            }
            break;
        }
        plan.day = ahead + TODAY;
        SET_CHAZZ_PLAN(PERIOD_NIGHT, ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY, CHARACTER_SHADOW_DUELIST,
                       EVENT_CRONIES_ASK_FOR_HELP);
        AddSaveDay(&plan);
        ahead = 3;
        for (;;) {
            period = PERIOD_MORNING;
            if (WEEKDAY(SaveData.today + ahead) == SATURDAY) ahead += 2;
            for (; period <= PERIOD_NIGHT; period++) {
                if (!FindSaveDay(SaveData.today + ahead, period)) {
                    plan.day = ahead + TODAY;
                    SET_CHAZZ_PLAN(period, ROOM_DUEL_ACADEMY_CLASSROOM, CHARACTER_JASMINE,
                                   EVENT_CHAZZ_DROPPED_OUT_RUMOR);
                    AddSaveDay(&plan);
                    break;
                }
            }
            if (period == PERIOD_COUNT) {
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
        plan.day = DAYS_UNTIL(day) + TODAY;
        SET_SCHOOL_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_EVENT, 1, CHARACTER_CROWLER,
                        EVENT_EXAM_ANNOUNCEMENT);
        AddSaveDay(&plan);
        plan.day = DAYS_UNTIL(date) + TODAY;
        SET_SCHOOL_PLAN(PERIOD_MORNING, ROOM_DUEL_ACADEMY_CLASSROOM, SCHEDULE_EXAM, 0, CHARACTER_BANNER,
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
