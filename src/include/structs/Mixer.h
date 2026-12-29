#ifndef MIXER_H
#define MIXER_H

/* a PCM voice of the software mixer (audio/mixSound.S) */
enum MixerVoiceFlag
{
    MIXER_VOICE_REVERSE = 1 << 1,
    MIXER_VOICE_PACKED = 1 << 2, /* the data are indexes into a table of deltas, runs and escapes */
    MIXER_VOICE_LOOP = 1 << 6,
    MIXER_VOICE_PLAYING = 1 << 7
};
typedef enum MixerVoiceFlag MixerVoiceFlag8 __attribute__((mode(QI)));

struct MixerVoice
{
    const s8 *data;
    s32 left; /* bytes until the end or the loop */
    u16 step; /* of the phase per output sample; 4096: one byte */
    u16 phase;
    u16 sample; /* bit 15: of the direct bank, else of the archive */
    MixerVoiceFlag8 flags;
    u8 volume;       /* of the note, before the pan */
    u8 volume_right; /* 128: full */
    u8 volume_left;
    s8 packed_value;
    s8 packed_repeat;
    const s8 *start;
};
ASSERT_SIZE(MixerVoice, 0x18);

/* both in one word: a step below 0x10000 also sets the phase to 0 */
#define VOICE_STEP_AND_PHASE(voice) (*(s32 *)&(voice)->step)

#define MIXER_VOICE_COUNT 12

/* plays what was mixed again later; the voices of EchoUnits[n] are the bit pairs of EchoVoices holding n + 1 */
struct EchoUnit
{
    s8 *buffer;        /* 256 blocks of 16 (left, right) samples; NULL: unit not in use */
    u32 active_voices; /* voices that echo now (from voices, minus those the SFX slots take); bit 30: on */
    u8 delay;          /* blocks, for the rate of the mixer */
    u8 base_delay;     /* for the highest rate */
    u8 position;       /* the block played now */
    u8 volume;         /* of the repeats; the voice itself is not changed */
    union
    {
        u32 all;
        struct
        {
            s32 voices:30; /* 2 bits per voice, the first voice highest */
            u32 on:2;
        } bits;
    } voices;
    u8 next_volume;
    u8 next_delay;
    s8 clear_countdown; /* from 60, while the volume is 0, until ClearEchoBuffer */
    u8 unused_13;
};
ASSERT_SIZE(EchoUnit, 0x14);

#define ECHO_BLOCK_SIZE  32
#define ECHO_BUFFER_SIZE (256 * ECHO_BLOCK_SIZE)

extern struct MixerVoice MixerVoices[MIXER_VOICE_COUNT];
extern struct EchoUnit EchoUnits[3];
struct MixerOutput
{
    u8 samples[2][32]; /* right (FIFO A), left (FIFO B); half of them mixed per interrupt */
    /* of the time MixSound took in the interrupts since the last frame, and of the frame before */
    u16 load_sum;
    u16 load_count;
    u16 last_load_sum;
    u16 average_load;
};
ASSERT_SIZE(MixerOutput, 0x48);
extern struct MixerOutput MixerOutput;
extern u8 MixerCode[]; /* MixSound runs here, in IWRAM */

extern u32 EchoVoices; /* 2 bits per mixer voice: 0 dry, n: EchoUnits[n - 1] */
extern u32 MixerDmaDummy;

/* a DMA channel that feeds a FIFO ends once it is set to a transfer that does not repeat */
#define STOP_FIFO_DMA(n, samples)                                  \
    {                                                              \
        vu32 *dma = &REG_DMA##n##SAD;                              \
                                                                   \
        dma[0] = (u32)(samples);                                   \
        dma[1] = (u32)(&MixerDmaDummy);                            \
        dma[2] = DMACNT_ENABLE | DMACNT_32 | DMACNT_DST_FIXED | 4; \
        dma[2];                                                    \
        REG_DMA##n##CNT_H = (DMACNT_32 | DMACNT_DST_FIXED) >> 16;  \
        dma[2];                                                    \
    }

void MixSound(void);
void InitMixer(void);
void SetMixerRate(u32 rate);
void ClearEchoBuffer(s32 index);
void InitTwoEchoUnits(s8 *buffer);
void InitEchoUnit(s8 *buffer);
void SetEchoVolume(s32 index, s32 volume, s32 now);
void SetEchoDelay(s32 index, s32 delay, s32 now);
void SetVoiceEcho(s32 index, s32 voice, s32 on);

#endif
