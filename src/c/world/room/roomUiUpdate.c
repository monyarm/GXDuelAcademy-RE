#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void LoadRoomBackground(u32 room, u32 period);
void F_0809C9A8(s32 set);
void F_0809C9FC(u32 size, u32 a1);
void DrawLocationBanner(void);
void DrawClockWeekday(void);
void DrawPeriodIcon(void);

u32 RoomUiUpdate(void) {
    if (RoomState.unk_154_3) LoadRoomBackground(SaveData.room, SaveData.period);
    RoomState.unk_154_3 = 0;
    F_0809C9A8(0);
    if (RoomDialog.open) F_0809C9FC(0x9001E, 0);
    DrawLocationBanner();
    DrawClockWeekday();
    DrawPeriodIcon();
    return 1;
}
