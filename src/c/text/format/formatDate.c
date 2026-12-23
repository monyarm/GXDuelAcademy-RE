#include "global.h"
#include "game/gfx.h"
#include "game/calendar.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"

extern const char *const calendar_month_table[];
extern const char *const calendar_weekday_table[];
void StrCopy(char *dst, const char *src);
void StrCat(char *dst, const char *src);
void ReplaceIntegerInTemplate(char *dst, const char *template, s32 number);
void DaysToYearMonthDay(u32 days, s32 *year, s32 *month, s32 *day);

/* writes a day's date, with its weekday when wanted */
void FormatDate(u16 days, char *out, u16 with_weekday) {
    s32 year, month, day;
    u16 week_day = days % 7u;

    DaysToYearMonthDay(days, &year, &month, &day);
    if (IS_JAPANESE_ROM()) {
        StrCopy(out, str_6_d_7);
        LoadDataInWordChuncks(out, calendar_month_table[month - 1], 2);
        if (day <= 9) out[4] = ' ';
        else out[4] = day / 10 + '0';
        out[5] = day % 10 + '0';
        if (with_weekday) LoadDataInWordChuncks(out + 10, calendar_weekday_table[week_day], 2);
        else out[8] = 0;
    } else {
        ReplaceIntegerInTemplate(out, str_6_d_7, day);
        switch (day) {
            case 1:
            case 21:
            case 31:
                StrCat(out, str_st);
                break;
            case 2:
            case 22:
                StrCat(out, str_nd);
                break;
            case 3:
            case 23:
                StrCat(out, str_rd);
                break;
            default:
                StrCat(out, str_th);
                break;
        }
        StrCat(out, calendar_month_table[month - 1]);
        if (with_weekday) {
            StrCat(out, str_item_10);
            StrCat(out, calendar_weekday_table[week_day]);
        }
    }
}
