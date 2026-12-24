#ifndef UNK_1DC_H
#define UNK_1DC_H

/* a sprite made by AllocateSprite */
struct ObjWindowPiece
{
    s16 x;
    s16 y;
    u16 unk_4;
    u16 unk_6;
    u16 unk_8_0:12;
    u16 unk_8_12:4;
    u16 tile;
    u16 flags;   /* 0x200: not drawn */
    u16 scale_x; /* 0x100: full size */
    u16 scale_y;
    u16 unk_12;
    u16 unk_14;
    u8 unk_16[2];
    u32 unk_18;
};
struct ObjWindowPiece *AllocateSprite(s16 x, s16 y, u16 tile);

/* what SysState.unk_1DC points at in the screens at 0x080A4000..0x080A8000 */
struct Unk1DC
{
    u8 unk_0[4];
    void (*unk_4)(void); /* the SysState.vblank_callback the screen replaced */
    s16 unk_8;
    s16 frames;
    u16 unk_C;
    u8 unk_E[2];
    u8 unk_10_0:4;
    u8 unk_10_4:4;
    u8 unk_11;
    s16 unk_12;
    s16 unk_14;
    u8 unk_16[2];
    u32 unk_18;
    u16 unk_1C;
    u8 unk_1E[4];
    u16 choice; /* 0 .. choice_count - 1 */
    u8 unk_24[0x28];
    u16 unk_4C;
    u16 unk_4E;
    u16 unk_50;
    s16 unk_52;
    u16 unk_54;
    u16 picture_scroll;
    u8 unk_58[0x208];
    u16 choice_count;
    u8 unk_262[0xA];
    const char *choice_texts[4];
    s16 choice_cards[4]; /* when the choices are cards */
    u8 unk_284[0x200];
    struct ObjWindowPiece *choice_sprites[4][4];
    u16 unk_4C4;
    u16 unk_4C6;
    s16 unk_4C8;
    s16 unk_4CA;
    s16 unk_4CC;
    s16 unk_4CE;
    u16 unk_4D0;
    u16 unk_4D2;
    struct ObjWindowPiece *arrows[4];
    u8 unk_4E4[0x1C];
    void *unk_500[7];
    struct ObjWindowPiece *picture_sprites[4];
    u16 picture_sprite_count;
    u8 unk_52E[2];
    struct ObjWindowPiece *unk_530[3];
    u16 unk_53C;
    u16 unk_53E;
    u32 unk_540;
    u8 unk_544_0:1;
    u8 unk_544_1:1;
    u8 unk_544_2:1;
    u8 unk_544_3:1;
    u8 unk_544_4:1;
    u8 unk_544_5:1;
    u8 unk_544_6:1;
    u8 unk_544_7:1;
    u8 unk_545_0:4;
    u8 unk_545_4:4;
    u8 unk_546[2];
};
ASSERT_SIZE(Unk1DC, 0x548);

#endif
