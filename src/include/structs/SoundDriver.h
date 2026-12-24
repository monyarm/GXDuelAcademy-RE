#ifndef SOUND_DRIVER_H
#define SOUND_DRIVER_H

#include "structs/SfxSlot.h"

/* a track of the song that plays (RE/research/sound_engine.md) */
struct SongTrack
{
    u8 unk_0[4];
    u16 position; /* of its next command, from the song's data on */
    u8 unk_6[14];
    u8 flags;
    u8 unk_15[5];
    u8 unk_1A;
    u8 unk_1B[5];
};
ASSERT_SIZE(SongTrack, 0x20);

#define SONG_TRACK_COUNT 16

struct SoundDriver
{
    const u8 *sfx_data; /* of the requested sound effect in place of the table's */
    u32 unk_4;
    u32 unk_8;
    u32 unk_C;
    u32 unk_10;
    const u8 *song_data;
    s32 song_position; /* in frames; -1: not started */
    u32 unk_1C;
    u32 unk_20;
    struct SongTrack tracks[SONG_TRACK_COUNT];
    struct SfxSlot sfx_slots[SFX_SLOT_COUNT];
    u16 flags; /* SOUND_* below */
    u16 requested_song;
    s16 requested_sfx; /* negative: none */
    s16 song;
    u8 unk_36C[2];
    u16 sfx_pitch;
    u16 sfx_target_pitch; /* of the requested sound effect, as the next ones */
    u16 sfx_pitch_step;
    u16 unk_374;
    u16 unk_376;
    u16 unk_378;
    u16 unk_37A;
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
    u8 unk_382[3];
    u8 previous_volume;
    u8 fade_in_speed; /* of the requested song, 0 to start at full volume */
    u8 sfx_volume;
    u8 sfx_rotation;  /* which of the four channel orders its parts take */
    s8 master_volume; /* scales target_volume; 16: full */
    u8 mixer_rate;    /* of the mixing rates sound_rate_tune lists */
    u8 unk_38B;
    u8 unk_38C[0x10];
    u8 unk_39C;
    u8 unk_39D[3];
};
ASSERT_SIZE(SoundDriver, 0x3A0);

#define SOUND_STOP_SONG    1
#define SOUND_STOP_SFX     4
#define SOUND_STEREO       0x10
#define SOUND_SONG_PLAYING 0x80
#define SOUND_PAUSED       0x2000 /* UpdateSound does nothing */
#define SOUND_SONG_STARTED 0x4000

extern struct SoundDriver SoundDriver;

#endif
