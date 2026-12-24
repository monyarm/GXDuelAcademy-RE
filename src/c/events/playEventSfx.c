#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/RoomState.h"

extern const u16 sound_sfx_index[];

s32 PlayEventSfx(u32 effect) {
    u16 sound = sound_sfx_index[effect];

    if (!RoomState.unk_154_6) {
        RoomState.unk_154_6 = 1;
        PlaySfx(sound);
        return 0;
    }
    RoomState.unk_154_6 = 0;
    return 1;
}
