#ifndef SPRITE_OBJECT_H
#define SPRITE_OBJECT_H

/* A sprite object of the ObjAnimeInit family (ObjAnimeInit sets it up: +0 layout, +0xE, +0x10,
   flags at +0x12/+0x13; ObjAnimeSetAnim, ObjAnimeUpdate and ObjAnimeDraw run it), embedded in
   ScreenWork and TimedDuelScreen. Fields unk_<offset>[_<bit>] until named. */
struct SpriteObject
{
    u32 unk_0_0:16;
    u32 unk_0_16:16;
    u32 unk_4;
    u16 unk_8_0:6;
    u16 unk_8_6:4;
    u16 unk_8_10:6;
    u8 unk_A[0x2];
    u32 unk_C_0:6;
    u32 unk_C_6:4;
    u32 unk_C_10:6;
    u32 unk_C_16:16;
    u8 unk_10_0:1;
    u8 unk_10_1:7;
    u8 unk_11;
    u8 unk_12_0:7;
    u8 unk_12_7:1;
    u8 unk_13_0:1;
    u8 unk_13_1:2;
    u8 unk_13_3:5;
}; /* size 0x14 */

#endif
