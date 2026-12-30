#include "global.h"
#include "audio_ids.h"
#include "game/calendar.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound sound);
u16 CanMoveInCalendar(u32 day, CalendarMove32 move);
void UpdateCalendarGrid(void);
void DrawMonthName(u32 month);
void MoveListRowUp(void);
void MoveListRowDown(void);
void FillPdaCalendarMaps(void);
void FillPdaCalendarMapsSwapped(void);
void DrawPdaCalendar(void);
void DrawPdaCalendarDayRecord(u32 day);

/* to the same day of the month before or after, or that month's last */
#define MOVE_MONTH(key, move, change_month)                                                          \
    if (SysState.keys_released & (key) && CanMoveInCalendar(CALENDAR_SCREEN->day, move)) {           \
        u16 days;                                                                                    \
                                                                                                     \
        change_month;                                                                                \
        CALENDAR_SCREEN->day = DateToDays(CALENDAR_SCREEN->month.year, CALENDAR_SCREEN->month.month, \
                                          CALENDAR_SCREEN->month.day);                               \
        days = GetNumberOfDaysInMonth(CALENDAR_SCREEN->month.year, CALENDAR_SCREEN->month.month);    \
        if (days < CALENDAR_SCREEN->month.day) CALENDAR_SCREEN->month.day = days;                    \
        UpdateCalendarGrid();                                                                        \
        CALENDAR_SCREEN->text_step = DAY_TEXT_DATE;                                                  \
        DrawMonthName(CALENDAR_SCREEN->month.month);                                                 \
        PlaySfx(SOUND_CURSOR);                                                                       \
    }

#define MOVE_DAYS(key, move, days)                                                                  \
    if (SysState.keys_pressed & (key)) {                                                            \
        if (CanMoveInCalendar(CALENDAR_SCREEN->day, move)) {                                        \
            u32 month = CALENDAR_SCREEN->month.month;                                               \
                                                                                                    \
            CALENDAR_SCREEN->day += (days);                                                         \
            DaysToDate(CALENDAR_SCREEN->day, &CALENDAR_SCREEN->month);                              \
            if (CALENDAR_SCREEN->month.month != month) DrawMonthName(CALENDAR_SCREEN->month.month); \
            UpdateCalendarGrid();                                                                   \
            CALENDAR_SCREEN->text_step = DAY_TEXT_DATE;                                             \
            PlaySfx(SOUND_CURSOR);                                                                  \
        } else PlaySfx(SOUND_ERROR);                                                                \
    }

/* the calendar's keys: moving to a day, or with A in the text of what happens on it; 1 when it is closed */
s32 RunPdaCalendar(void) {
    if (CALENDAR_SCREEN->text_shown) {
        if (SysState.keys_pressed & KEY_UP && CALENDAR_SCREEN->text_top != 0) MoveListRowUp();
        if (SysState.keys_pressed & KEY_DOWN && CALENDAR_SCREEN->text_top + 16 < CALENDAR_SCREEN->text_height)
            MoveListRowDown();
        if (SysState.keys_pressed & (KEY_A | KEY_B)) {
            FillPdaCalendarMaps();
            CALENDAR_SCREEN->text_shown = 0;
            PlaySfx(SOUND_CANCEL);
        }
        DrawPdaCalendar();
    } else {
        MOVE_MONTH(KEY_L, MOVE_MONTH_BACK, {
            CALENDAR_SCREEN->month.month--;
            if (CALENDAR_SCREEN->month.month == 0) {
                CALENDAR_SCREEN->month.month = 12;
                CALENDAR_SCREEN->month.year--;
            }
        })
        MOVE_MONTH(KEY_R, MOVE_MONTH_ON, {
            CALENDAR_SCREEN->month.month++;
            if (CALENDAR_SCREEN->month.month > 12u) {
                CALENDAR_SCREEN->month.month = 1;
                CALENDAR_SCREEN->month.year++;
            }
        })
        MOVE_DAYS(KEY_UP, MOVE_WEEK_BACK, -7)
        MOVE_DAYS(KEY_DOWN, MOVE_WEEK_ON, 7)
        MOVE_DAYS(KEY_LEFT, MOVE_DAY_BACK, -1)
        MOVE_DAYS(KEY_RIGHT, MOVE_DAY_ON, 1)
        if (CALENDAR_SCREEN->text_step < DAY_TEXT_NIGHT + 1u) DrawPdaCalendarDayRecord(CALENDAR_SCREEN->day);
        DrawPdaCalendar();
        if (SysState.keys_pressed & KEY_A) {
            if (CALENDAR_SCREEN->text_step > (u32)DAY_TEXT_NIGHT) {
                FillPdaCalendarMapsSwapped();
                CALENDAR_SCREEN->text_shown = 1;
                PlaySfx(SOUND_CONFIRM);
            }
        } else if (SysState.keys_pressed & KEY_B) {
            PlaySfx(SOUND_CANCEL);
            return 1;
        }
    }
    return 0;
}
