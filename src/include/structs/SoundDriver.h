#ifndef SOUND_DRIVER_H
#define SOUND_DRIVER_H

#include "structs/SfxSlot.h"

struct SoundDriver
{
    u32 unk_0;
    u32 unk_4;
    u32 unk_8;
    u32 unk_C;
    u32 unk_10;
    u32 unk_14;
    u32 unk_18;
    u32 unk_1C;
    u32 unk_20;
    u8 unk_24[4];
    u16 unk_28;
    u8 unk_2A[0xE];
    u8 unk_38;
    u8 unk_39[5];
    u8 unk_3E;
    u8 unk_3F[0x1E5];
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
    u16 volume;    /* of the song, 8.8 fixed point, 16 = full; moves to target_volume */
    u8 fade_speed; /* in 1/16 a frame */
    u8 target_volume;
    u8 unk_382[3];
    u8 previous_volume;
    u8 fade_in_speed; /* of the requested song, 0 to start at full volume */
    u8 sfx_volume;
    u8 sfx_rotation; /* which of the four channel orders its parts take */
    u8 unk_389[1];
    u8 mixer_rate; /* of the mixing rates sound_rate_tune lists */
    u8 unk_38B;
    u8 unk_38C[0x10];
    u8 unk_39C;
    u8 unk_39D[0xF];
    u16 unk_3AC;
    u8 unk_3AE;
    u8 unk_3AF[0x101];
    u16 unk_4B0;
    u8 unk_4B2[4];
    u8 unk_4B6;
    u8 unk_4B7;
    u8 unk_4B8;
    u8 unk_4B9;
    u8 unk_4BA[0xA];
    u8 unk_4C4;
    u8 unk_4C5[0x3F];
    u16 unk_504;
    u16 unk_506;
    u16 unk_508;
    u16 unk_50A;
    u32 unk_50C;
    u32 unk_510_0:24;
    u8 unk_513;
    u8 unk_514;
    u8 unk_515;
    u8 unk_516;
    u8 unk_517;
    u32 unk_518;
    u8 unk_51C;
    u8 unk_51D;
    u8 unk_51E;
    u8 unk_51F[1];
    u32 unk_520;
    u32 unk_524;
    u8 unk_528[0xC];
    u32 unk_534;
    u8 unk_538[0xC];
    u8 unk_544;
    u8 unk_545[3];
    u32 unk_548;
    u8 unk_54C[0x76C];
    u32 unk_CB8;
    u16 unk_CBC;
    u16 unk_CBE;
    u16 unk_CC0;
    u8 unk_CC2[2];
};
ASSERT_SIZE(SoundDriver, 0xCC4);

#define SOUND_STOP_SONG    1
#define SOUND_STOP_SFX     4
#define SOUND_SONG_PLAYING 0x80

extern struct SoundDriver SoundDriver;

#endif
