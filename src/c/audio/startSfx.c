// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StartSfx(s32 sound) {
    struct SoundDriver *driver = &SoundDriver;

    if (sound & 0x8000) {
        struct SfxSlot *slot = driver->sfx_slots;
        s32 i = SFX_SLOT_COUNT;

        do {
            if (slot->flags & SFX_PLAYING && slot->sound == sound) return;
            slot++;
        } while (--i != 0);
    }
    driver->requested_sfx = sound;
    driver->sfx_volume = 16;
    driver->sfx_pitch = 0;
    driver->sfx_target_pitch = 0;
    driver->sfx_pitch_step = 0;
    driver->sfx_rotation = 0;
    driver->sfx_data = NULL;
    driver->echo_volume = -1;
    driver->echo_delay = -1;
    *(u16 *)&driver->sfx_volume_right = 0x3F3F;
}
