#include "global.h"
#include "structs/Date.h"
#include "sheets.h"
#include "game/bg.h"
#include "game/calendar.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"

extern const u8 ui_calendar_grid_pal[], ui_calendar_days_pal_0[], ui_calendar_icons_pal[],
    scene_pda_unknown_01[], scene_pda_ui_1[];
void UpdateCalendarGrid(void);
void DrawMonthName(u32 month);
void LoadCalendarGrayTile(void);
void DrawPdaCalendarDayRecord(u32 day);
void FillPdaCalendarMaps(void);
void DrawPdaCalendar(void);
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);

/* one step per call; 1 once the calendar is open. It shows the months from a year ago to a year from today */
s32 OpenPdaCalendar(void) {
    switch (PdaScreen.substep) {
        case 0:
            FastClearMemory(&ScreenWork, sizeof(struct CalendarScreen));
            CALENDAR_SCREEN->today_day = SaveData.today;
            DaysToDate(SaveData.today, &CALENDAR_SCREEN->today);
            CALENDAR_SCREEN->last_shown_date.year = CALENDAR_SCREEN->today.year + 1;
            CALENDAR_SCREEN->last_shown_date.month = CALENDAR_SCREEN->today.month;
            CALENDAR_SCREEN->last_shown_date.day = 1;
            CALENDAR_SCREEN->last_shown = StructDateToDays(&CALENDAR_SCREEN->last_shown_date);
            if (SaveData.today <= 395) {
                CALENDAR_SCREEN->first_shown = 0;
                /* a slip of the original for DaysToDate */
                ((void (*)(u32, struct Date *))DaysToYearMonthDay)(0, &CALENDAR_SCREEN->first_shown_date);
            } else {
                CALENDAR_SCREEN->first_shown_date.year = CALENDAR_SCREEN->today.year - 1;
                CALENDAR_SCREEN->first_shown_date.month = CALENDAR_SCREEN->today.month;
                CALENDAR_SCREEN->first_shown_date.day = 1;
                CALENDAR_SCREEN->first_shown = StructDateToDays(&CALENDAR_SCREEN->first_shown_date);
            }
            CALENDAR_SCREEN->day = CALENDAR_SCREEN->today_day;
            DaysToDate(CALENDAR_SCREEN->day, &CALENDAR_SCREEN->month);
            DaysToDate(CALENDAR_SCREEN->first_day, &CALENDAR_SCREEN->first);
            UpdateCalendarGrid();
            FastClearMemory(OBJ_TILE_ADDRESS(16), 512 * 32);
            LOAD_PALETTES(OBJ_PALETTE(3), ui_calendar_grid_pal, 1);
            LOAD_SHEET(OBJ_TILE_ADDRESS(16), ui_calendar_grid);
            LOAD_PALETTES(OBJ_PALETTE(4), ui_calendar_days_pal_0, 6);
            LOAD_SHEET(OBJ_TILE_ADDRESS(648), ui_calendar_days);
            LOAD_PALETTES(OBJ_PALETTE(10), ui_calendar_icons_pal, 1);
            LOAD_SHEET(OBJ_TILE_ADDRESS(640), ui_calendar_icons);
            *OBJ_COLOR(8) = 0;
            DrawMonthName(CALENDAR_SCREEN->month.month);
            PdaScreen.substep++;
            break;
        case 1:
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory(BG_MAP(0), 0x800);
            REG_BG3CNT = BGCNT_CHARBASE(2);
            LoadCalendarGrayTile();
            REG_BG3HOFS = 4;
            DrawPdaCalendarDayRecord(CALENDAR_SCREEN->day);
            REG_WIN0H = WINDOW_RANGE(120, 240);
            REG_WIN0V = WINDOW_RANGE(151, 25);
            REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
            REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG2 | WINCNT_OBJ | WINCNT_BLD;
            REG_DISPCNT |= DISPCNT_WIN0;
            FastClearMemory(BG_MAP(2), 0x800);
            CardPileBackgroundLoad(BG_MAP(2), 1, 15, 9, 200, scene_pda_unknown_01);
            PdaScreen.substep++;
            break;
        case 2:
            CardPileBackgroundLoad(BG_MAP(2), 1, 0, 15, 8, scene_pda_ui_1);
            PdaScreen.substep++;
            break;
        case 3:
            REG_BG0CNT = BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(3);
            FillPdaCalendarMaps();
            REG_DISPCNT |= DISPCNT_BG1 | DISPCNT_BG3;
            REG_BLDCNT = BLDCNT_BUILD(BLDCNT_BG0, BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3 | BLDCNT_OBJ, 1);
            REG_BLDALPHA = BLDALPHA_BUILD(8, 8);
            DrawPdaCalendar();
            PdaScreen.substep = 0;
            return 1;
    }
    return 0;
}
