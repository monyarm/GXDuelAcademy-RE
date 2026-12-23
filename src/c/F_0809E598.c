#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"
#include "structs/RoomState.h"

s32 F_080E2634(u32);
void PlayMusic(u32 song);

s32 F_0809E598(void) {
    REG_DISPCNT = DISPCNT_OBJ | DISPCNT_BG3 | DISPCNT_BG2 | DISPCNT_BG0;
    if (F_080E2634(SAVE_OPTION_0_3 + 1) == 1) {
        if (RoomState.unk_144 != 0xFFFF) PlayMusic(RoomState.unk_144);
        return 1;
    }
    return 0;
}
