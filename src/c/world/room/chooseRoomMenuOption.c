#include "global.h"
#include "structs/EventWork.h"

s32 RunOptionPicker(void);

s32 ChooseRoomMenuOption(void) {
    EventWork.result = RunOptionPicker();
    if (EventWork.result != 0) {
        EventWork.frames_left = 10;
        return 1;
    }
    return 0;
}
