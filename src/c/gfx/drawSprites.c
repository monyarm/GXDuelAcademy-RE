#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/ObjAnime.h"
#include "structs/Sprite.h"
#include "structs/SysState.h"

void AddOamEntry8bpp(u32 position, u16 shape, u16 tile);
/* its flags are a u8, but the code here passes them as they are */
void DrawAffineSprite(struct ObjAnime *anime, u32 position, u32 flags, u8 priority, u32 scale_rotation);

/* where the sprite's upper left corner goes, and its tiles */
#define CORNER(sprite) \
    POSITION((u16)((sprite)->x - (sprite)->origin_x), (u16)(sprite)->y - (sprite)->origin_y)
#define TILES(sprite) OBJ_TILE((sprite)->tile, SPRITE_PRIORITY(sprite), (sprite)->palette)

#define SET_FLAG_IF(condition, flags, flag)   \
    {                                         \
        u32 result;                           \
                                              \
        if (condition) result = flags | flag; \
        else result = (u16)flags;             \
        flags = result;                       \
    }

/* sorts the sprites by depth (counting sort) and draws them */
void DrawSprites(void) {
    struct SpriteList *list = SysState.sprites;
    struct Sprite *sprite, **sorted;
    u16 *end;
    s32 i;

    if (list == NULL || list->flags & SPRITES_HIDDEN) return;
    for (i = 0; i < SPRITE_COUNT; i++) list->depth_ends[i] = 0;
    sprite = list->sprites;
    for (i = 0; i < SPRITE_COUNT; i++, sprite++) list->depth_ends[sprite->depth]++;
    end = list->depth_ends;
    for (i = 0; i < SPRITE_COUNT - 1; i++) {
        end[1] += end[0];
        end++;
    }
    sprite = &list->sprites[SPRITE_COUNT - 1];
    for (i = SPRITE_COUNT - 1; i >= 0; i--, sprite--)
        list->sorted[--list->depth_ends[sprite->depth]] = sprite;

    sorted = list->sorted;
    for (i = 0; i < SPRITE_COUNT; i++, sorted++) {
        u32 shape;

        if (((*sorted)->flags & (SPRITE_AFFINE | SPRITE_HIDDEN)) == SPRITE_HIDDEN) continue;
        if (!((*sorted)->flags & SPRITE_USED)) break; /* the unused ones have the last depth */
        shape = (*sorted)->flags & (SPRITE_ATTRIBUTE_0 | SPRITE_FLIP_X | SPRITE_FLIP_Y);
        SET_FLAG_IF(list->flags & SPRITES_MOSAIC, shape, SPRITE_MOSAIC);
        SET_FLAG_IF(list->flags & SPRITES_BLENDED, shape, SPRITE_BLEND);
        if ((*sorted)->anime != NULL) {
            struct ObjAnime *anime;
            u16 mosaic = shape &= SPRITE_MOSAIC;
            u32 flags = mosaic ? OBJ_ANIME_MOSAIC : 0, both;

            if ((*sorted)->flags & SPRITE_MOSAIC) {
                flags |= OBJ_ANIME_MOSAIC;
                both = (u16)flags;
            } else both = (u16)flags;
            flags = both;
            SET_FLAG_IF((*sorted)->flags & SPRITE_MOSAIC, flags, OBJ_ANIME_MOSAIC);
            SET_FLAG_IF((*sorted)->flags & SPRITE_FLIP_X, flags, OBJ_ANIME_FLIP_X);
            SET_FLAG_IF((*sorted)->flags & SPRITE_FLIP_Y, flags, OBJ_ANIME_FLIP_Y);
            anime = (*sorted)->anime;
            if (!((*sorted)->flags & SPRITE_AFFINE))
                ObjAnimeDraw(anime, SCREEN_POSITION((u16)(*sorted)->x, (u16)(*sorted)->y), flags,
                             SPRITE_PRIORITY(*sorted));
            else
                DrawAffineSprite(anime, SCREEN_POSITION((u16)(*sorted)->x, (u16)(*sorted)->y), flags,
                                 SPRITE_PRIORITY(*sorted),
                                 SCALE_ROTATION((*sorted)->scale_y, (*sorted)->angle));
        } else if ((*sorted)->flags & SPRITE_8BPP) {
            AddOamEntry8bpp(CORNER(*sorted), shape | (*sorted)->shape,
                            OBJ_TILE((*sorted)->tile, SPRITE_PRIORITY(*sorted), 0));
        } else if (!((*sorted)->flags & SPRITE_AFFINE)) {
            AddOamEntry(CORNER(*sorted), shape | (*sorted)->shape, TILES(*sorted));
        } else {
            u32 position = CORNER(*sorted);
            u32 affine_shape = shape & SPRITE_ATTRIBUTE_0;

            affine_shape |= (*sorted)->shape;
            AddRotatedOamEntry(position, affine_shape, TILES(*sorted),
                               SCALE_ROTATION((*sorted)->scale_y, (*sorted)->angle));
        }
    }
}

void F_080A80BC(void) {}
