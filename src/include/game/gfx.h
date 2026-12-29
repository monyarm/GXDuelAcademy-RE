#ifndef GAME_GFX_H
#define GAME_GFX_H

#include "video.h"
#include "audio_ids.h"
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* a block of data after its size in bytes */
struct SizedData
{
    u32 size;
    u8 data[4];
};

/* copies width x height tiles into rows of 32 tiles (2D OBJ mapping) */
void LoadTiles2D(void *dst, const void *tiles, u16 width, u16 height);
/* position: SCREEN_POSITION; tile: OBJ_TILE */
void AddOamEntry(u32 position, enum ObjShape shape, u16 tile);
/* scale: y << 16 | x, 0x100 = 1 */
void AddScaledOamEntry(u32 position, u16 shape, u32 tile, u32 scale);
/* scale_rotation: SCALE_ROTATION; 128 is a full turn */
void AddRotatedOamEntry(u32 position, u16 shape, u16 tile, u32 scale_rotation);
void AddBlendedRotatedOamEntry(u32 position, u16 shape, u16 tile, u32 scale_rotation);
void AddRotatedOamEntry8bpp(u32 position, u16 shape, u16 tile, u32 scale_rotation);
void AddBlendedRotatedOamEntry8bpp(u32 position, u16 shape, u16 tile, u32 scale_rotation);
void AddTransformedOamEntry(u32 position, u32 tile_shape, u32 pa_pb, u32 pc_pd);
/* set matrix `index` of the OAM copy */
void SetOamAffineRotScale(u16 index, u16 scale, u16 angle);
void SetOamScale(u16 index, u32 x, u32 y);
void SetOamMatrix(u16 index, u32 pa_pb, u32 pc_pd);
void ClearScreenFade(void);
void PlaySfx(enum Sound sound);

/* the last character of the cartridge's game code is the region: 'J', 'E' or 'P' */
#define IS_JAPANESE_ROM() (CARTRIDGE_GAME_CODE[1] >> 8 == 'J')

/* loads a picture {u16 colors, u16 pad[3], colors, u16 tiles, u16 pad[3], tiles}; returns its number of tiles */
#define DEFINE_LOAD_PICTURE(name, palettes, vram)                             \
    u32 name(u16 color, u16 tile, const u16 *picture) {                       \
        u32 size = picture[0] * 2;                                            \
        const u16 *tile_count = (const u16 *)((u8 *)picture + (size + 8));    \
        const u8 *tiles = (u8 *)picture + (size + 16);                        \
                                                                              \
        LoadDataInWordChuncks((vram) + tile * 32, tiles, *tile_count * 32);   \
        LoadDataInWordChuncks((palettes) + color, picture + 4, *picture * 2); \
        return *tile_count;                                                   \
    }

/* the body of AddOamEntry's variants; `more_0` and `more_1` are further bits of the first two attributes */
#define ADD_OAM_ENTRY(more_0, more_1, tile_attribute)                                          \
    u16 x = position;                                                                          \
    u16 y = position >> 16;                                                                    \
    u16 shape_0 = shape & 0xFF00;                                                              \
    u16 shape_1 = shape << 8 & 0xFE00;                                                         \
                                                                                               \
    if (OAM_BUFFER->count != OAM_ENTRIES) {                                                    \
        struct OamEntry *entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER); \
        entry->attribute_0 = shape_0 | (y & 0xFF) | (more_0);                                  \
        entry->attribute_1 = shape_1 | (x & 0x1FF) | (more_1);                                 \
        entry->attribute_2 = tile_attribute;                                                   \
        OAM_BUFFER->count++;                                                                   \
    }

#define OBJ_CENTER_CASE(shape, half_width, half_height) \
    case shape:                                         \
        x -= half_width;                                \
        y -= half_height;                               \
        break;

/* the body of the functions that add a rotated or scaled OBJ: `position` is its center, and it may draw on twice its
   size. `locals`: more declarations; `set_matrix` sets matrix OAM_BUFFER->affine_count */
#define ADD_AFFINE_OAM_ENTRY(more_0, tile_attribute, locals, set_matrix)                       \
    u16 x = position;                                                                          \
    u16 y = position >> 16;                                                                    \
    locals;                                                                                    \
                                                                                               \
    if (OAM_BUFFER->count != OAM_ENTRIES && OAM_BUFFER->affine_count != OAM_AFFINE_MATRICES) { \
        struct OamEntry *entry;                                                                \
                                                                                               \
        switch (shape) {                                                                       \
            OBJ_CENTER_CASE(OBJ_8x8, 4, 4)                                                     \
            OBJ_CENTER_CASE(OBJ_8x16, 4, 8)                                                    \
            OBJ_CENTER_CASE(OBJ_8x32, 4, 16)                                                   \
            OBJ_CENTER_CASE(OBJ_16x8, 8, 4)                                                    \
            OBJ_CENTER_CASE(OBJ_16x16, 8, 8)                                                   \
            OBJ_CENTER_CASE(OBJ_16x32, 8, 16)                                                  \
            OBJ_CENTER_CASE(OBJ_32x8, 16, 4)                                                   \
            OBJ_CENTER_CASE(OBJ_32x16, 16, 8)                                                  \
            OBJ_CENTER_CASE(OBJ_32x32, 16, 16)                                                 \
            OBJ_CENTER_CASE(OBJ_32x64, 16, 32)                                                 \
            OBJ_CENTER_CASE(OBJ_64x32, 32, 16)                                                 \
            OBJ_CENTER_CASE(OBJ_64x64, 32, 32)                                                 \
        }                                                                                      \
        entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER);                  \
        entry->attribute_0 = shape_0 | (y & 0xFF) | OBJ_ATTR0_AFF_DBL | (more_0);              \
        entry->attribute_1 = (x & 0x1FF) | shape_1 | OAM_BUFFER->affine_count << 9;            \
        entry->attribute_2 = tile_attribute;                                                   \
        set_matrix;                                                                            \
        OAM_BUFFER->count++;                                                                   \
        OAM_BUFFER->affine_count++;                                                            \
    }
#define OAM_SHAPE_LOCALS          \
    u16 shape_0 = shape & 0xFF00; \
    u16 shape_1 = shape << 8 & 0xFE00
/* and SCALE_ROTATION in its halves */
#define OAM_TRANSFORM_LOCALS(scale_rotation) \
    OAM_SHAPE_LOCALS;                        \
    u16 scale = (scale_rotation) >> 16;      \
    u16 angle = (scale_rotation)

#endif
