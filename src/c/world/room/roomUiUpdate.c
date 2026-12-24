#include "global.h"
#include "game/room.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void LoadRoomBackground(u32 room, u32 period);
void DrawLocationBanner(void);
void DrawClockWeekday(void);
void DrawPeriodIcon(void);

u32 RoomUiUpdate(void) {
    if (RoomState.reload_background) LoadRoomBackground(SaveData.room, SaveData.period);
    RoomState.reload_background = 0;
    LoadMessageWindow(0);
    if (RoomDialog.open) DrawMessageWindow(FULL_WINDOW, 0);
    DrawLocationBanner();
    DrawClockWeekday();
    DrawPeriodIcon();
    return 1;
}
