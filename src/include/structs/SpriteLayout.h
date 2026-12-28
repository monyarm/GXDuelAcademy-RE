#ifndef SPRITE_LAYOUT_H
#define SPRITE_LAYOUT_H

/* The ROM data of an ObjAnime (docs/RE/research/sprite_layouts.md). Offsets count from the start of
   the structure that holds them. */
struct SpriteLayout
{
    u32 patterns; /* a SpriteSection of SpritePattern */
    u32 anims;    /* a SpriteSection of SpriteAnim */
    u32 palette;  /* a SpritePalette */
    u32 tiles;    /* a u32 and the tiles, when ObjAnimeDraw loads them */
};

struct SpriteSection
{
    u16 count;
    u16 unused_2;
    u32 offsets[0];
};

struct SpritePalette
{
    u16 count;
    u16 unused_2;
};

struct SpritePiece
{
    u8 tile_x;
    u8 tile_y;
    s16 x;
    s16 y;
    u16 flip:2;
    u16 unused_6_2:2;
    u16 shape:2;
    u16 size:2;
    u16 palette:4;
    u16 unused_6_12:4;
};

struct SpritePattern
{
    u8 count;
    u8 unused_1[3];
    struct SpritePiece pieces[0];
};

struct SpriteStep
{
    u16 pattern;
    u8 duration;
    u8 unused_3;
};

struct SpriteAnim
{
    u8 count;
    u8 unused_1[3];
    struct SpriteStep steps[0];
};

#endif
