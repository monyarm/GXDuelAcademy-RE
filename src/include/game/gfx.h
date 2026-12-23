#ifndef GAME_GFX_H
#define GAME_GFX_H

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
/* copies width x height tiles into rows of 32 tiles (2D OBJ mapping) */
void LoadTiles2D(void *dst, const void *tiles, u16 width, u16 height);
/* position: y << 16 | x; shape: OAM attribute 0's shape | attribute 1's size >> 8 */
void AddOamEntry(u32 position, u16 shape, u16 tile);
/* scale: y << 16 | x, 0x100 = 1 */
void AddScaledOamEntry(u32 position, u16 shape, u16 tile, u32 scale);
void ClearScreenFade(void);
void PlaySfx(u32 sound);

#define SCREEN_POSITION(x, y)           ((y) << 16 | (x))
#define OBJ_TILE_PALETTE(tile, palette) ((tile) << 16 | (palette)) /* ObjAnimeInit */

/* the last character of the cartridge's game code is the region: 'J', 'E' or 'P' */
extern const u8 rom_game_code[];
#define IS_JAPANESE_ROM() ((*(const u16 *)(rom_game_code + 2) >> 8) == 'J')

#endif
