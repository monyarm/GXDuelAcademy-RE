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

/* A piece of a frame, drawn as one OBJ. Its attributes are bits of an OBJ's attributes in another order. */
struct SpritePiece
{
    u16 tile; /* in the frame's own tiles; when these are in VRAM: column | row << 8 */
    s16 x;
    s16 y;
    u16 attributes; /* enum SpritePieceMask */
};

enum SpritePieceMask
{
    PIECE_FLIP = 3,     /* as OBJ_ANIME_FLIP_X, OBJ_ANIME_FLIP_Y */
    PIECE_SHAPE = 0x30, /* enum ObjShape */
    PIECE_SIZE = 0xC0,
    PIECE_PALETTE = 0xF00,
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
