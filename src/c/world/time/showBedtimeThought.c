#include "global.h"
#include "game/calendar.h"
#include "game/room.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

s32 ShowBedtimeThought(void) {
    RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
    if (RoomState.wait_frames <= 0) {
        RoomState.wait_frames = 0;
        switch (WEEKDAY(SaveData.today)) {
            case FRIDAY:
                RoomState.message = MESSAGE_TOMORROW_IS_SATURDAY;
                break;
            case SATURDAY:
                RoomState.message = MESSAGE_TOMORROW_IS_SUNDAY;
                break;
            default:
                RoomState.message = MESSAGE_TIRED;
                break;
        }
        return 1;
    }
    return 0;
}
