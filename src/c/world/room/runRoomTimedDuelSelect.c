#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);
s16 GetPlayingSong(void);
void RoomCleanupForMenu(u32);
u16 F_080C8AB4(void);
u16 RunTimedDuelSelect(void);

/* opens the choice of the timed duel from a room; ends the choice's steps, not the room's */
s32 RunRoomTimedDuelSelect(void) {
    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                REG_DISPCNT = 0;
                RoomState.unk_144 = GetPlayingSong();
                RoomCleanupForMenu(0);
                SysState.step_2++;
            }
            break;
        case 1:
            if (F_080C8AB4() == 1) SysState.step_2++;
            break;
        case 2:
            if (RunTimedDuelSelect() == 1) SysState.step_2++;
            break;
        case 3:
            SysState.step_1 = 0;
            SysState.step_2 = 0;
            SysState.step_3 = 0;
            SysState.step_4 = 0;
            break;
    }
    return 0;
}
