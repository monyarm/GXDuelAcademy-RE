#include "global.h"
#include "structs/SysState.h"

void ClearDayEvent(void) {
    u32 i;

    SysState.event = 0;
    SysState.unused_214 = 0;
    for (i = 0; i < 4; i++) SysState.unused_216[i] = 0;
    SysState.date_shown = 0;
    SysState.room_visited = 0;
    SysState.advance_day_pending = 0;
    SysState.first_night_handled = 0;
    SysState.map_area = 0xFFFF;
}
