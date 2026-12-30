#include "global.h"
#include "rooms.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/ScreenWork.h"
#include "structs/TextState.h"

void FormatDate(u32 day, char *out, u32 with_weekday);
void PdaFormatTime(u32 day, char *out, u32 with_weekday);
u16 FormatDayRecord(u32 day, u16 period, char *out);
void DrawTextCursorLine(u16 y);
void CopyCanvasRows(void *dst, u32 row, u32 rows);
void FillRowTextMap(void);

#define WHOLE_DAY  3
#define LINE_SPACE 2

#define DRAW_OUTLINED(x, y, color, text)             \
    DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, text); \
    DrawText(x, y, color, text)

/* a line below what was drawn, and the next part comes under it */
#define END_PART()             \
    DrawTextCursorLine(y + 1); \
    y += 4 + LINE_SPACE;       \
    TextState.bottom = y

/* a part of the day: its name and what is recorded for it, or an empty line */
#define DRAW_PERIOD(name, period)               \
    y = TextState.bottom;                       \
    TextState.large = 0;                        \
    DRAW_OUTLINED(1, y, TEXT_DARK_GRAY, name);  \
    y = TextState.bottom + LINE_SPACE;          \
    TextState.large = 0;                        \
    if (FormatDayRecord(day, period, record)) { \
        DRAW_OUTLINED(3, y, 9, record);         \
        y = TextState.bottom + LINE_SPACE;      \
    } else y += 12

/* the text of what is recorded for the calendar's day: the date as a sprite, the rest in the text box */
void DrawPdaCalendarDayRecord(u32 day) {
    char date[256];
    char record[512];
    s32 y;

    switch (CALENDAR_SCREEN->text_step) {
        case DAY_TEXT_DATE:
            TextState.large = 1;
            TextState.pixels_4bpp = 1;
            InitTextCanvas(8, 2);
            if (IS_JAPANESE_ROM()) FormatDate(CALENDAR_SCREEN->day, date, 0);
            else PdaFormatTime(CALENDAR_SCREEN->day, date, 0);
            DRAW_OUTLINED(0, 4, TEXT_DARK_GRAY, date);
            CopyTextToBg(OBJ_TILE_ADDRESS(592), 0);
            CopyCanvasRows(OBJ_TILE_ADDRESS(592), 0, 1);
            CopyCanvasRows(OBJ_TILE_ADDRESS(624), 1, 1);
            LoadDataInWordChuncks(OBJ_TILE_ADDRESS(624), OBJ_TILE_ADDRESS(600), 8 * 32);
            CALENDAR_SCREEN->text_step = DAY_TEXT_WHOLE_DAY;
            return;
        case DAY_TEXT_WHOLE_DAY:
            TextState.large = 0;
            InitTextCanvasWrap(12, 64, 1, 2);
            if (FormatDayRecord(day, WHOLE_DAY, record)) {
                DRAW_OUTLINED(3, 14, 9, record);
                y = TextState.bottom + LINE_SPACE;
            } else y = 14 + 12;
            END_PART();
            CALENDAR_SCREEN->text_step = DAY_TEXT_AM;
            break;
        case DAY_TEXT_AM:
            DRAW_PERIOD(ui_am, PERIOD_MORNING);
            END_PART();
            CALENDAR_SCREEN->text_step = DAY_TEXT_PM;
            break;
        case DAY_TEXT_PM:
            DRAW_PERIOD(ui_pm, PERIOD_AFTERNOON);
            END_PART();
            CALENDAR_SCREEN->text_step = DAY_TEXT_NIGHT;
            break;
        case DAY_TEXT_NIGHT:
            DRAW_PERIOD(ui_night, PERIOD_NIGHT);
            TextState.pixels_4bpp = 0;
            TextState.bottom = y;
        default:
            CALENDAR_SCREEN->text_step = DAY_TEXT_DONE;
            break;
    }
    CALENDAR_SCREEN->text_top = 0;
    CALENDAR_SCREEN->text_height = (y + 7) / 8;
    CopyCanvasRows(BG_TILE_ADDRESS(2, 0x1BE), 0, 16);
    FillRowTextMap();
}
