#ifndef SFX_SLOT_H
#define SFX_SLOT_H

/* a sound effect that plays; UpdateSfxSlot runs it, and it takes over one of the song's tracks: slots 0-3 the GB
   sound channels 0-3, slots 4-7 the PCM tracks 15-12 */
struct SfxSlot
{
    const u8 *data;
    const u8 *return_data; /* where command FA returns; NULL for none */
    u16 pitch;
    u8 control;        /* the note's setting: PSG length/duty or wave shape */
    u8 channel_volume; /* 0 to 63; of the note, before the slot's volume */
    u16 delay;         /* frames until the next command */
    s16 sound;
    u16 volume_slide_step; /* in 1/256 volume a frame */
    u16 volume_slide_accum;
    u16 target_pitch;
    u16 pitch_step;
    u16 sample; /* of the note (PCM sample id) */
    u16 first_pitch;
    u8 priority;
    u8 slots;               /* a bit for each slot the sound uses */
    u8 loop_count;          /* remaining iterations of the FC loop */
    u8 flags;               /* SFX_* below */
    u8 volume;              /* 0 to 16 */
    u8 echo_active;         /* the echo has been enabled for this slot */
    u8 changed;             /* 1: the volume, 0x80: the pan */
    u8 no_restart;          /* the same sound does not start over it */
    u8 attenuation;         /* 0 to 16 */
    s8 volume_slide_target; /* negative: none */
    u8 volume_right;        /* 0 to 63 */
    u8 volume_left;
};
ASSERT_SIZE(SfxSlot, 0x28);

#define SFX_STOPPING 8
#define SFX_PLAYING  0x80

#define SFX_SLOT_COUNT 8
#define PCM_SFX_SLOT   4 /* the first with a mixer voice */

extern struct SfxSlot SfxSlots[SFX_SLOT_COUNT]; /* SoundDriver.sfx_slots */

#endif
