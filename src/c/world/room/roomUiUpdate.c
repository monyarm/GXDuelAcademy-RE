#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

void F_0809C854(u32 room, u32 period);
void F_0809C9A8(s32 set);
void F_0809C9FC(u32 size, u32 a1);
void DrawLocationBanner(void);
void F_0809CBF4(void);
void DrawPeriodIcon(void);

/* draws the room's window and banner again */
u32 RoomUiUpdate(void) {
    if (RoomState.unk_154_3) F_0809C854(SaveData.room, SaveData.period);
    RoomState.unk_154_3 = 0;
    F_0809C9A8(0);
    if (RoomDialog.open) F_0809C9FC(0x9001E, 0);
    DrawLocationBanner();
    F_0809CBF4();
    DrawPeriodIcon();
    return 1;
}
