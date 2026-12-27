#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/RoomState.h"
#include "audio_ids.h"

extern const u16 sound_sfx_index[SOUND_COUNT + 1];

s32 PlayEventSfx(u32 effect) {
    u16 sound = sound_sfx_index[effect];

    if (!RoomState.called_before) {
        RoomState.called_before = 1;
        PlaySfx(sound);
        return 0;
    }
    RoomState.called_before = 0;
    return 1;
}
