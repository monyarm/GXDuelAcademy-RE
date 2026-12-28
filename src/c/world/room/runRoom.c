#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/steps.h"
#include "structs/RoomState.h"

#define HAS_FRAME_WORK(step) ((step) != 0 && (step) != 6)

extern const StepFunc room_steps[];

void CountRoomFrame(void);
void UpdateRoomFrame(void);

s32 RunRoom(void) {
    s32 step;

    if (room_steps[step = SysState.step_1] != NULL) {
        s32 current;

        if (HAS_FRAME_WORK(step)) CountRoomFrame();
        if (room_steps[SysState.step_1]()) {
            SysState.step_1++;
            RESET_STEPS_FROM_2();
            RoomState.step_started = 0;
        }
        current = SysState.step_1;
        if (HAS_FRAME_WORK(current)) UpdateRoomFrame();
        return 0;
    }
    return 1;
}
