#ifndef SFX_SLOT_H
#define SFX_SLOT_H

/* a sound effect that plays; UpdateSfxSlot runs it, and it takes over one of the song's tracks: slots 0-3 the GB
   sound channels 0-3, slots 4-7 the PCM tracks 15-12 */
struct SfxSlot
{
    const u8 *data;
    u8 unk_4[4];
    u16 pitch;
    u8 unk_A[2];
    u16 unk_C;
    s16 sound;
    u8 unk_10[4];
    u16 target_pitch;
    u16 pitch_step;
    u8 unk_18[2];
    u16 first_pitch;
    u8 priority;
    u8 slots; /* a bit for each slot the sound uses */
    u8 unk_1E;
    u8 flags;  /* SFX_* below */
    u8 volume; /* 0 to 16 */
    u8 echo_active; /* the echo has been enabled for this slot */
    u8 changed;     /* 1: the volume, 0x80: the pan */
    u8 no_restart;  /* the same sound does not start over it */
    u8 attenuation; /* 0 to 16 */
    u8 unk_25;
    u8 volume_right; /* 0 to 63 */
    u8 volume_left;
};
ASSERT_SIZE(SfxSlot, 0x28);

#define SFX_STOPPING 8
#define SFX_PLAYING  0x80

#define SFX_SLOT_COUNT 8
#define PCM_SFX_SLOT   4 /* the first with a mixer voice */

extern struct SfxSlot SfxSlots[SFX_SLOT_COUNT]; /* SoundDriver.sfx_slots */

#endif
