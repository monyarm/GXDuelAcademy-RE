#include "global.h"
#include "game/room.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/RoomState.h"
#include "structs/SysState.h"

extern const StepFunc room_steps[];
void HideRoomLayers(void);
void CloseMessageWindow(void);

/* a room step that runs the steps 1..5 itself, then goes on with step 14 */
s32 RunRoomStartAgain(void) {
    u32 i;

    if (!RoomState.step_started) {
        SysState.step_2 = 1;
        RoomState.command_started = 0;
        RoomState.work_cleared = 0;
        for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        RoomState.step_started = 1;
    }
    if (room_steps[SysState.step_2]()) {
        SysState.step_2++;
        RESET_STEPS_FROM_3();
    }
    if (SysState.step_2 == 6) {
        HideRoomLayers();
        CloseMessageWindow();
        NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_ADVANCE_TIME);
        return 1;
    }
    return 0;
}
