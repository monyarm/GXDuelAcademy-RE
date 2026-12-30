#ifndef SPRITE_H
#define SPRITE_H

struct ObjAnime;

#define SPRITE_COUNT 128

enum SpriteFlag
{
    SPRITE_USED = 1,
    SPRITE_FLIP_X = 0x10,
    SPRITE_FLIP_Y = 0x20,
    SPRITE_AFFINE = 0x100, /* drawn with scale_x, scale_y and angle */
    SPRITE_HIDDEN = 0x200, /* if SPRITE_AFFINE is not set */
    SPRITE_BLEND = 0x400,
    SPRITE_MOSAIC = 0x1000,
    SPRITE_8BPP = 0x2000,
    SPRITE_ATTRIBUTE_0 = 0x3F00, /* those which are bits of the OAM entry */
};
typedef enum SpriteFlag SpriteFlag16 __attribute__((mode(HI)));

/* made by AllocateSprite */
struct Sprite
{
    s16 x;
    s16 y;
    u16 origin_x; /* the point of the picture that is at x, y */
    u16 origin_y;
    u16 tile:12;
    u16 palette:4;
    u16 shape; /* of sprite_shapes */
    SpriteFlag16 flags;
    u16 scale_x; /* 0x100: full size */
    u16 scale_y;
    u16 angle;
    u16 depth; /* bits 0-4: the order in the priority, 5-6: the priority */
    u8 unused_16[2];
    struct ObjAnime *anime; /* drawn instead of the tiles unless NULL */
};
ASSERT_SIZE(Sprite, 0x1C);

/* for all sprites */
enum SpriteListFlag
{
    SPRITES_HIDDEN = 1,
    SPRITES_MOSAIC = 2,
    SPRITES_BLENDED = 4,
};
typedef enum SpriteListFlag SpriteListFlag16 __attribute__((mode(HI)));

/* what SysState.sprites points at */
struct SpriteList
{
    SpriteListFlag16 flags;
    u16 depth_ends[SPRITE_COUNT]; /* counting sort by depth (DrawSprites) */
    u8 unused_102[2];
    u8 oam[0x404];
    struct Sprite sprites[SPRITE_COUNT];
    struct Sprite *sorted[SPRITE_COUNT];
};
ASSERT_SIZE(SpriteList, 0x1508);

/* by height and width: 8, 16, 32, 64 pixels; 0xFFFF where the hardware has no such shape */
extern const u16 sprite_shapes[4 * 4];
#define SPRITE_SIDE(pixels)         ((pixels) / 16 - (pixels) / 64)
#define SPRITE_SHAPE(width, height) sprite_shapes[SPRITE_SIDE(height) * 4 + SPRITE_SIDE(width)]

#define SHOW_SPRITE(sprite)                   ((sprite)->flags &= ~(SPRITE_AFFINE | SPRITE_HIDDEN))
#define HIDE_SPRITE(sprite)                   ((sprite)->flags |= SPRITE_HIDDEN)
#define SPRITE_PRIORITY(sprite)               ((sprite)->depth >> 5 & 3)
#define SET_SPRITE_PRIORITY(sprite, priority) ((sprite)->depth = ((sprite)->depth & 31) | (priority) << 5)
#define SET_SPRITE_ORDER(sprite, order)       ((sprite)->depth = ((sprite)->depth & 96) | (order))

struct Sprite *AllocateSprite(s16 x, s16 y, u16 tile);
u32 CreateSprites(struct Sprite **sprites, u32 position, u32 size, u32 tile, enum SpriteFlag flags);
void InitSprites(void *list); /* sizeof(struct SpriteList) */
void FreeSprite(struct Sprite *sprite);
void MoveSprites(struct Sprite **sprites, u32 count, u32 position);
void DrawSprites(void);
void CloseSprites(void);

#endif
