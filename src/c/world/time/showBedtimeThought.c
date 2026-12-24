#include "global.h"
#include "game/calendar.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

s32 ShowBedtimeThought(void) {
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    if (RoomState.wait_frames <= 0) {
        RoomState.wait_frames = 0;
        switch (WEEKDAY(SaveData.today)) {
            case 5:
                RoomState.unk_146 = 50;
                break;
            case 6:
                RoomState.unk_146 = 51;
                break;
            default:
                RoomState.unk_146 = 52;
                break;
        }
        return 1;
    }
    return 0;
}
