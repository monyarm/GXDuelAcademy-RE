#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/RoomState.h"

s32 FadeIn(u32);
void PlayMusic(u32 song);

s32 FadeInRoom(void) {
    REG_DISPCNT = DISPCNT_OBJ | DISPCNT_BG3 | DISPCNT_BG2 | DISPCNT_BG0;
    if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) {
        if (RoomState.previous_song != 0xFFFF) PlayMusic(RoomState.previous_song);
        return 1;
    }
    return 0;
}
