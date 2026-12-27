#include "global.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/screen.h"
#include "structs/RoomState.h"

void ClearDialogueFunction(s32 index);
void HideRoomLayers(void);
void CloseMessageWindow(void);
u16 AdvanceTime(void);
s32 RunDay(void);

/* or for the screen an event asked for */
s32 LeaveRoomForNextDay(void) {
    u32 i;

    REG_DISPCNT = 0;
    for (i = 0; i < 3; i++) ClearDialogueFunction(i);
    HideRoomLayers();
    CloseMessageWindow();
    CloseSprites();
    SysState.vblank_callback = NULL;
    if (RoomState.next_screen != NULL) {
        StartScreen(RoomState.next_screen);
        return 0;
    }
    if (SysState.room_visited == 0) SysState.days_passed = AdvanceTime();
    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
    StartScreen(RunDay);
    return 0;
}
