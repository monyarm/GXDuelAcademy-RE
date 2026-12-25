#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/RoomState.h"

u16 FadeOut(u32);

u32 FadeOutRoom(void) {
    u16 done = 0;

    if (!RoomState.step_started) {
        RoomState.step = done;
        RoomState.step_started = 1;
    }
    done = FadeOut(SAVE_ANIMATION_SPEED + 1);
    return done;
}
