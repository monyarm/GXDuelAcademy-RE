#ifndef SFX_SLOT_H
#define SFX_SLOT_H

/* One of the 8 sound-effect slots in SoundDriver (+0x224, 0x28 bytes each; UpdateSfxSlot runs
   one, StartSfx looks for a free one): a playing effect takes over a PSG/PCM track. Fields
   unk_<offset>[_<bit>] until named. */
struct SfxSlot
{
    u32 unk_0;
    u8 unk_4[0x4];
    u16 unk_8;
    u8 unk_A[0x2];
    u16 unk_C;
    s16 unk_E; /* sound id (StartSfx compares it) */
    u8 unk_10[0x4];
    u16 unk_14;
    u16 unk_16;
    u8 unk_18[0x2];
    u16 unk_1A;
    u8 unk_1C;
    u8 unk_1D;
    u8 unk_1E;
    u8 unk_1F_0:7;
    u8 unk_1F_7:1; /* slot in use */
    u8 unk_20;
    u8 unk_21;
    u8 unk_22;
    u8 unk_23;
    u8 unk_24;
    u8 unk_25;
    u8 unk_26;
    u8 unk_27;
};

#endif
