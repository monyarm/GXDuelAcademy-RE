#ifndef SOUND_DRIVER_H
#define SOUND_DRIVER_H

#include "structs/SfxSlot.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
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
    u8 unk_24[0x4];
    u16 unk_28;
    u8 unk_2A[0xE];
    u8 unk_38;
    u8 unk_39[0x5];
    u8 unk_3E;
    u8 unk_3F[0x1E5];
    struct SfxSlot unk_224[8];
    u16 unk_364_0:4;
    u16 unk_364_4:1;
    u16 unk_364_5:2;
    u16 unk_364_7:1;
    u16 unk_364_8:1;
    u16 unk_364_9:4;
    u16 unk_364_13:1;
    u16 unk_364_14:2;
    u16 unk_366;
    u16 unk_368_0:12;
    u16 unk_368_12:1;
    u16 unk_368_13:1;
    u16 unk_368_14:2;
    u16 unk_36A;
    u8 unk_36C[0x2];
    u16 unk_36E;
    u16 unk_370;
    u16 unk_372;
    u16 unk_374;
    u16 unk_376;
    u16 unk_378;
    u16 unk_37A;
    u16 unk_37C;
    u16 unk_37E;
    u8 unk_380;
    u8 unk_381;
    u8 unk_382[0x4];
    u8 unk_386;
    u8 unk_387;
    u8 unk_388;
    u8 unk_389[0x1];
    u8 unk_38A;
    u8 unk_38B;
    u8 unk_38C[0x10];
    u8 unk_39C;
    u8 unk_39D[0xF];
    u16 unk_3AC;
    u8 unk_3AE;
    u8 unk_3AF[0x101];
    u16 unk_4B0;
    u8 unk_4B2[0x4];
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
    u32 unk_510_24:8;
    u8 unk_514;
    u8 unk_515;
    u8 unk_516;
    u8 unk_517;
    u32 unk_518;
    u8 unk_51C;
    u8 unk_51D;
    u8 unk_51E;
    u8 unk_51F[0x1];
    u32 unk_520;
    u32 unk_524;
    u8 unk_528[0xC];
    u32 unk_534;
    u8 unk_538[0xC];
    u8 unk_544;
    u8 unk_545[0x3];
    u32 unk_548;
    u8 unk_54C[0x76C];
    u32 unk_CB8;
    u16 unk_CBC_0:16;
    u16 unk_CBE;
    u16 unk_CC0;
    u8 unk_CC2[0x2];
}; /* size 0xCC4 */

extern struct SoundDriver SoundDriver;

#endif
