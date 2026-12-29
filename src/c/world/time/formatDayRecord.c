#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
u32 FindSaveDay(u32, Period32);
const char *LoadDuelistShortName(u32 character);
void ReplaceStringInTemplate(char *out, const char *template, const char *text);
const char *GetScheduleText(u32 record);
void StrCopy(char *out, const char *text);

/* writes the text of what is recorded for a day; 0 if there is nothing */
s32 FormatDayRecord(u32 day, u16 n, char *out) {
    char text[256];
    u32 record = FindSaveDay(day, n);

    if (record != 0 && SaveData.days[record].hidden == 0) {
        if (out != NULL) {
            if (SaveData.days[record].kind == 3) {
                ReplaceStringInTemplate(text, str_5_s_7_and_5_s_7,
                                        LoadDuelistShortName(SaveData.days[record].character));
                ReplaceStringInTemplate(out, text, GetScheduleText(record));
            } else {
                StrCopy(out, GetScheduleText(record));
            }
        }
        return 1;
    }
    return 0;
}
