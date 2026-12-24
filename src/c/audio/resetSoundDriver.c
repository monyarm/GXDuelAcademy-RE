// compiler: agbcc
#include "global.h"
#include "structs/SfxSlot.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

void SoundLoadWaveData(struct SoundDriver *driver, u32 shape, u32 volume);

void ResetSoundDriver(void) {
    struct SoundDriver *driver = &SoundDriver;
    struct SongTrack *track;
    struct SfxSlot *slot;
    s32 i;

    driver->flags = 0;
    driver->requested_song = -1;
    driver->requested_sfx = -1;
    driver->volume.part.fraction = 0;
    driver->volume.part.whole = 16;
    driver->target_volume = 16;
    driver->fade_speed = 16;
    driver->master_volume = 16;
    driver->song_position = -1;
    driver->extra_samples = NULL;
    driver->extra_sfx = NULL;
    for (track = driver->tracks, i = SONG_TRACK_COUNT - 1; i >= 0; track++, i--) track->flags = 0;
    for (slot = &driver->sfx_slots[SFX_SLOT_COUNT - 1], i = SFX_SLOT_COUNT - 1; i >= 0; slot--, i--) {
        slot->flags = 0;
        slot->data = NULL;
    }
    SoundLoadWaveData(driver, 0, 0);
    REG_SOUND3CNT_X = 0x8000;
    InitMixer();
}
