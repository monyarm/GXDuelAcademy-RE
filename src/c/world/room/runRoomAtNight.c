#include "global.h"
#include "game/room.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/steps.h"
#include "structs/RoomState.h"

#define HAS_FRAME_WORK(step) ((step) != NIGHT_ROOM_INIT && (step) != NIGHT_ROOM_END_DAY)

extern const StepFunc night_room_steps[];

void CountRoomFrame(void);
void UpdateRoomFrame(void);

s32 RunRoomAtNight(void) {
    s32 step;

    if (night_room_steps[step = SysState.step_1] != NULL) {
        s32 current;

        if (HAS_FRAME_WORK(step)) CountRoomFrame();
        if (night_room_steps[SysState.step_1]()) {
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
