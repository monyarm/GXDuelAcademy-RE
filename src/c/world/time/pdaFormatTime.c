#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
extern const char *const calendar_month_short_table[];
extern const char *const calendar_weekday_short_table[];
u32 DaysToYearMonthDay(u16 days, u32 *year, u32 *month, u32 *day);
void F_080DCA50(u16 days, char *out, u16 weekday);
void ReplaceIntegerInTemplate(char *out, const char *template, s32 value);
void StrCat(char *out, const char *text);

/* writes a date as "3rd Sep", with `weekday` also its weekday */
void PdaFormatTime(u16 days, char *out, u16 weekday) {
    u32 year, month, day;
    u16 day_of_week = days % 7u;

    DaysToYearMonthDay(days, &year, &month, &day);
    if (IS_JAPANESE_ROM()) {
        F_080DCA50(days, out, weekday);
        return;
    }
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
    StrCat(out, calendar_month_short_table[month - 1]);
    if (weekday) {
        StrCat(out, str_item_10);
        StrCat(out, calendar_weekday_short_table[day_of_week]);
    }
}
