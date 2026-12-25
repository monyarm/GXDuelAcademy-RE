#ifndef GAME_GFX_H
#define GAME_GFX_H

/* a sprite's size in pixels: OAM attribute 0's shape | attribute 1's size >> 8 */
enum ObjShape
{
    OBJ_8x8 = 0,
    OBJ_16x16 = 0x40,
    OBJ_32x32 = 0x80,
    OBJ_64x64 = 0xC0,
    OBJ_16x8 = 0x4000,
    OBJ_32x8 = 0x4040,
    OBJ_32x16 = 0x4080,
    OBJ_64x32 = 0x40C0,
    OBJ_8x16 = 0x8000,
    OBJ_8x32 = 0x8040,
    OBJ_16x32 = 0x8080,
    OBJ_32x64 = 0x80C0,
    OBJ_FLIP_X = 0x10,
    OBJ_FLIP_Y = 0x20,
    OBJ_BLENDED = 0x400,
};

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
/* copies width x height tiles into rows of 32 tiles (2D OBJ mapping) */
void LoadTiles2D(void *dst, const void *tiles, u16 width, u16 height);
/* position: SCREEN_POSITION; shape: enum ObjShape; tile: OBJ_TILE */
void AddOamEntry(u32 position, u16 shape, u16 tile);
/* scale: y << 16 | x, 0x100 = 1 */
void AddScaledOamEntry(u32 position, u16 shape, u32 tile, u32 scale);
/* scale_rotation: SCALE_ROTATION; 128 is a full turn */
void AddRotatedOamEntry(u32 position, u16 shape, u16 tile, u32 scale_rotation);
void ClearScreenFade(void);
void PlaySfx(u32 sound);

/* REG_WINnH, REG_WINnV */
#define WINDOW_RANGE(from, to)            ((from) << 8 | (to))
#define SCREEN_POSITION(x, y)             ((y) << 16 | (x))
#define SCREEN_X(position)                ((u16)(position))
#define SCREEN_Y(position)                ((position) >> 16)
#define OBJ_TILE(tile, priority, palette) ((palette) << 12 | (priority) << 10 | (tile))
/* AddScaledOamEntry; 256 = 1 */
#define OBJ_SCALE(x, y)                 ((u16)(y) << 16 | (x))
#define SCALE_ROTATION(scale, rotation) ((scale) << 16 | (rotation))
#define OBJ_TILE_ADDRESS(tile)          ((u8 *)&OBJ_VRAM + (tile) * 32)
#define OBJ_TILE_PALETTE(tile, palette) ((tile) << 16 | (palette)) /* ObjAnimeInit */

/* the last character of the cartridge's game code is the region: 'J', 'E' or 'P' */
extern const u8 rom_game_code[];
#define IS_JAPANESE_ROM() ((*(const u16 *)(rom_game_code + 2) >> 8) == 'J')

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
    if (OAM_BUFFER->count != 128) {                                                            \
        struct OamEntry *entry = (struct OamEntry *)(OAM_BUFFER->count * 8 + (u32)OAM_BUFFER); \
        entry->attribute_0 = shape_0 | (y & 0xFF) | (more_0);                                  \
        entry->attribute_1 = shape_1 | (x & 0x1FF) | (more_1);                                 \
        entry->attribute_2 = tile_attribute;                                                   \
        OAM_BUFFER->count++;                                                                   \
    }

#endif
