#include "global.h"
#include "game/room.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);
s16 GetPlayingSong(void);
void RoomCleanupForMenu(u32);
u16 InitTimedDuelSelect(void);
u16 RunTimedDuelSelect(void);

/* ends the choice's steps, not the room's */
s32 RunRoomTimedDuelSelect(void) {
    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                REG_DISPCNT = 0;
                RoomState.previous_song = GetPlayingSong();
                RoomCleanupForMenu(0);
                SysState.step_2++;
            }
            break;
        case 1:
            if (InitTimedDuelSelect() == 1) SysState.step_2++;
            break;
        case 2:
            if (RunTimedDuelSelect() == 1) SysState.step_2++;
            break;
        case 3:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_LOAD_SCREEN);
            SysState.step_2 = 0;
            SysState.step_3 = 0;
            SysState.step_4 = 0;
            break;
    }
    return 0;
}
