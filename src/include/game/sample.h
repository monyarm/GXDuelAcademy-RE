#ifndef GAME_SAMPLE_H
#define GAME_SAMPLE_H

#include "structs/SoundDriver.h"

/* a PCM sample of the archive or the direct bank */
struct Sample
{
    s32 rate;   /* 4096: that of the mixer */
    s32 length; /* negative: packed, the length in the low 24 bits */
    s32 loop;   /* negative: none */
    s8 data[1]; /* packed: 64 deltas come before them */
};
#define PACKED_SAMPLE_LENGTH(length) ((length) & 0xFFFFFF)
#define PACKED_SAMPLE_DELTAS         64

/* a sample id: its number in one of the tables, and flags */
#define SAMPLE_NUMBER(id) ((id) & 0xFFF)
#define SAMPLE_REVERSE    0x4000
#define SAMPLE_EXTRA      0x2000 /* of SoundDriver.extra_samples */
#define SAMPLE_DIRECT     0x8000 /* of the direct bank; neither: of the archive */

extern const struct Sample *const sound_archive_ptr_table[], *const sound_direct_table[];
extern const u16 sound_rate_tune[5];
extern const u16 sound_pcm_pitch[]; /* 4096: the sample's own rate */
void *memcpy(void *dst, const void *src, u32 size);

/* for the rate the mixer runs at */
static inline s32 ScaleToMixerRate(s32 rate) {
    u16 tune[5];
    u8 kind;

    memcpy(tune, sound_rate_tune, sizeof(tune));
    kind = SoundDriver.mixer_rate;
    if (kind == 0) return rate;
    return tune[kind] * rate >> 12;
}

#endif
