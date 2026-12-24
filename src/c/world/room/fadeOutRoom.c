#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/RoomState.h"

u16 FadeOut(u32);

u32 FadeOutRoom(void) {
    u16 done = 0;

    if (!RoomState.unk_154_0) {
        RoomState.step = done;
        RoomState.unk_154_0 = 1;
    }
    done = FadeOut(SAVE_ANIMATION_SPEED + 1);
    return done;
}
