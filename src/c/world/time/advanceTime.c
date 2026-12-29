#include "global.h"
#include "game/calendar.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/plan.h"
#include "rooms.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 GetFlag(Flag16 flag);
void SetFlag(Flag16 flag);
void ClearFlag(Flag16 flag);
u32 FindNextEvent(void);
u32 GetCurrentDayEvent(void);
void SortSaveDays(void);
void TakeFromCounter(u32 counter, u32 count);
void AddToCounter(enum Counter counter, u32 count);
void PlanPartOfDay(u32 new_day);
void UpdateHeadChecksum(void);

/* On a school day (Monday to Friday afternoon) this goes on to the next event of the week, or to Friday
   night; from then on it is one part of the day after the other.
   Returns how many days have passed */
u32 AdvanceTime(void) {
    u32 days = 0;
    u32 weekday = WEEKDAY(SaveData.today);
    u32 i;

    if ((weekday >= 1 && weekday <= 4) || (weekday == 5 && SaveData.period <= 1u)) {
        u32 found = 0;
        u32 index = FindNextEvent();

        if (WEEKDAY(SaveData.today) == MONDAY && SaveData.period == PERIOD_MORNING &&
            GetFlag(FLAG_DAY_OVER) == 1) {
            u32 today = GetCurrentDayEvent();

            if (today != 0) index = today;
        }
        if (index != 0) {
            u32 day = SaveData.days[index].day;
            u32 shift;

            /* counted from the Sunday before */
            weekday = WEEKDAY(SaveData.today);
            shift = weekday - TODAY;
            day += shift;
            if ((day >= 1 && day <= 4) || (day == 5 && SaveData.days[index].period <= 2u)) {
                days = day - weekday;
                SaveData.period = SaveData.days[index].period;
                found = 1;
            }
        }
        if (!found) {
            days = FRIDAY - WEEKDAY(SaveData.today);
            SaveData.period = PERIOD_NIGHT;
            SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
            SetFlag(FLAG_DAY_OVER);
        }
    } else {
        weekday = WEEKDAY(SaveData.today);
        if ((weekday == 5 || weekday == 6 || weekday == 0) && SaveData.period == PERIOD_NIGHT &&
            !GetFlag(FLAG_DAY_OVER)) {
            SetFlag(FLAG_DAY_OVER);
            days = 0;
            goto same_day;
        }
        SaveData.period++;
        if (SaveData.period == PERIOD_COUNT) {
            days = 1;
            SaveData.period = PERIOD_MORNING;
        }
    }
    if (days != 0) {
        struct SaveDay *day = &SaveData.days[1];

        SaveData.day_count = 0;
        for (i = 1; i < DAYS_COUNT; i++, day++) {
            if (day->day == 0) continue;
            if (day->day > days) {
                day->day -= days;
                SaveData.day_count++;
            } else {
                day->day = 0;
                day->period = PERIOD_NONE;
                day->character = CHARACTER_BASTION;
                day->room = ROOM_CURRENT_ROOM;
                day->busy = 0;
            }
        }
        SortSaveDays();
        for (i = 0; i < COUNTER_COUNT; i++)
            if (SaveData.counters[i].daily) TakeFromCounter(i, days);
        if (SaveData.player.dorm == DORM_SLIFER) AddToCounter(COUNTER_DAYS_IN_SLIFER, days);
        ClearFlag(FLAG_TALKED_TO_SARTYR_TODAY);
        SaveData.today += days;
        SysState.date_shown = 0;
    }
same_day:
    PlanPartOfDay(days != 0);
    UpdateHeadChecksum();
    return days;
}
