#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

u16 CanMoveInCalendar(u32 day, CalendarMove32 move);
void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

/* the calendar's arrows: L and R to the other months, up and down for the text; lit while their key is held */
void DrawCalendarArrows(void) {
    if (CanMoveInCalendar(CALENDAR_SCREEN->day, MOVE_MONTH_BACK)) {
        u32 tile = SysState.keys_held & KEY_L ? 0xA6E4 : 0xA6E0;
        AddOamEntry(SCREEN_POSITION(16, 21), OBJ_16x16, tile);
    }
    if (CanMoveInCalendar(CALENDAR_SCREEN->day, MOVE_MONTH_ON)) {
        u32 tile = SysState.keys_held & KEY_R ? 0xA6E6 : 0xA6E2;
        AddOamEntry(SCREEN_POSITION(88, 21), OBJ_16x16, tile);
    }
    if (CALENDAR_SCREEN->text_top) {
        u32 tile = 5;

        if (CALENDAR_SCREEN->text_shown && SysState.keys_held & KEY_UP) tile = 6;
        AddOamEntry(SCREEN_POSITION(232, 24), OBJ_8x16, tile | 0xA680);
    }
    if (CALENDAR_SCREEN->text_top + 16 < CALENDAR_SCREEN->text_height) {
        u32 tile = 5;

        if (CALENDAR_SCREEN->text_shown && SysState.keys_held & KEY_DOWN) tile = 6;
        AddFlippedOamEntry(SCREEN_POSITION(232, 136), OBJ_8x16, tile | 0xA680, 0x2000);
    }
}
