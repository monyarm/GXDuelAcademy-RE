#ifndef SOUND_DRIVER_H
#define SOUND_DRIVER_H

#include "structs/SfxSlot.h"

/* a track of the song that plays (docs/RE/research/sound_engine.md) */
struct SongTrack
{
    u16 pitch;         /* the note index or PSG frequency */
    u8 control;        /* the note's setting: PSG length/duty or wave shape */
    u8 channel_volume; /* of the note */
    u16 position;      /* of its next command, from the song's data on */
    u16 offset;        /* from position, of the command stream */
    u16 return_offset; /* of the 9X replay, where it comes back */
    u16 return_position;
    u16 delay;        /* frames until the next command */
    u8 vibrato_phase; /* steps by 24 a frame into sound_vibrato_lfo */
    u8 vibrato_depth;
    u8 envelope_rise_speed; /* F4 */
    u8 envelope_fall_speed; /* F5 */
    u8 envelope_rise;       /* counters, 255 at a note on while the speed is set */
    u8 envelope_fall;
    u8 flags;
    s8 fade_countdown; /* of the fade that flag bit 2 runs */
    u8 fade_rate;      /* volume = fade_countdown * fade_rate >> 2 */
    u8 repeat_count;   /* events the 9X replay has left */
    u8 volume_right;   /* 0 to 63 */
    u8 volume_left;
    u8 next_sample; /* in sample_list, from 1 on; 0: the track plays its own */
    s8 instrument;  /* in instruments; 0: the samples its notes name */
    u16 sample;     /* id of the note's sample */
    s16 detune;     /* added to pitch */
};
ASSERT_SIZE(SongTrack, 0x20);

#define SONG_TRACK_COUNT 16

struct SoundDriver
{
    const u8 *sfx_data;     /* of the requested sound effect in place of the table's */
    const u16 *sample_list; /* sample ids that one track plays one after the other in place of its own */
    const u16 *requested_sample_list; /* of the requested song, as the other requested_ ones */
    const u16 *instruments;           /* sample ids by SongTrack.instrument */
    const u16 *requested_instruments;
    const u8 *song_data;
    s32 song_position;     /* in frames; -1: not started */
    const void *extra_sfx; /* what the numbers with bit 13 set mean, as extra_samples */
    const void *extra_samples;
    struct SongTrack tracks[SONG_TRACK_COUNT];
    struct SfxSlot sfx_slots[SFX_SLOT_COUNT];
    u16 flags;          /* SOUND_* below */
    s16 requested_song; /* negative: none */
    s16 requested_sfx;  /* negative: none */
    s16 song;
    s16 sample_list_pitch;
    u16 sfx_pitch;
    u16 sfx_target_pitch; /* of the requested sound effect, as the next ones */
    u16 sfx_pitch_step;
    u16 requested_tempo;
    u16 tempo;       /* 256: a unit of delay is a frame */
    s16 echo_delay;  /* negative: disabled */
    s16 echo_volume; /* negative: disabled */
    u8 sfx_volume_right;
    u8 sfx_volume_left;
    union
    {
        u16 fixed;
        struct
        {
            u8 fraction;
            u8 whole; /* 16: full */
        } __attribute__((packed)) part;
    } __attribute__((packed)) volume; /* of the song; moves to target_volume */
    u8 fade_speed;                    /* in 1/16 a frame */
    u8 target_volume;
    u16 playing_slots; /* bit 2 n: SFX slot n plays; its high byte clears those PCM voices from the echo */
    u8 lowest_sfx_attenuation; /* of the SFX slots that play, 16 for none; stored in master_volume */
    u8 previous_volume;
    u8 fade_in_speed; /* of the requested song, 0 to start at full volume */
    u8 sfx_volume;
    u8 sfx_rotation;      /* which of the four channel orders its parts take */
    s8 master_volume;     /* scales target_volume; 16: full */
    u8 mixer_rate;        /* of the mixing rates sound_rate_tune lists */
    u8 sample_list_track; /* the track that plays sample_list, from 1 on */
    u8 playing_instruments[SONG_TRACK_COUNT];
    u8 plays_optional_parts; /* 0: silences what the tracks mark as such */
    u8 tempo_fraction;
    u8 song_volume;          /* set by the song; 128: full */
    u8 previous_song_volume; /* song_volume the output volume was last set for */
};
ASSERT_SIZE(SoundDriver, 0x3A0);

#define SOUND_STOP_SONG    1
#define SOUND_STOP_SFX     4
#define SOUND_STEREO       0x10
#define SOUND_SONG_PLAYING 0x80
#define SOUND_WAVE_BANK    0x200  /* the half of wave RAM that plays */
#define SOUND_PAUSED       0x2000 /* UpdateSound does nothing */
#define SOUND_SONG_STARTED 0x4000

extern struct SoundDriver SoundDriver;

#endif
