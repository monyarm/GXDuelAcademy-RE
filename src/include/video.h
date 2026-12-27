#ifndef VIDEO_H
#define VIDEO_H

/* Places in video memory and the words the hardware and the game's drawing functions take, by what they mean. */

/* the n-th palette of 16 colors, or a single color */
#define BG_PALETTE(n)  ((u8 *)(&PLTT) + (n) * 32)
#define OBJ_PALETTE(n) ((u8 *)(&OBJ_PLTT) + (n) * 32)
#define BG_COLOR(n)    ((u16 *)(&PLTT) + (n))

/* the parts of a color, 0..31 each (RGB puts them together) */
#define COLOR_RED(color)   ((color) & 31)
#define COLOR_GREEN(color) ((color) >> 5 & 31)
#define COLOR_BLUE(color)  ((color) >> 10 & 31)
#define COLOR_MAX          31
/* RGB with the parts put together the other way round, which some of the code needs */
#define BGR(b, g, r) ((b) << 10 | (g) << 5 | (r))

/* the two pixels in a byte of a 16-color tile, and a color of one of the 16 palettes as an 8bpp pixel has it */
#define LEFT_PIXEL(byte)              ((byte) & 15)
#define RIGHT_PIXEL(byte)             ((byte) >> 4)
#define PIXEL_PAIR(left, right)       (((left) & 15) | ((right) & 15) << 4)
#define PALETTE_COLOR(palette, color) ((palette) << 4 | (color))

/* where a background's control register puts its tiles and its map */
#define BGCNT_TILES(control) ((((control) & BGCNT_CHARBASE(3)) << 12) + (u32) & VRAM)
#define BGCNT_MAP(control)   ((((control) & BGCNT_SCREENBASE(31)) << 3) + (u32) & VRAM)
#define OBJ_COLOR(n)         ((u16 *)(&OBJ_PLTT) + (n))

/* a tile of 16 colors: of BGs in one of the four blocks BGCNT_CHARBASE chooses from, of sprites */
#define BG_TILE_ADDRESS(block, tile) ((u8 *)(&VRAM) + (block) * 0x4000 + (tile) * 32)
#define OBJ_TILE_ADDRESS(tile)       ((u8 *)(&OBJ_VRAM) + (tile) * 32)

/* the screen map BGCNT_SCREENBASE(n) shows, and a cell of it */
#define BG_MAP(n)            ((u8 *)(&VRAM) + (n) * 0x800)
#define BG_MAP_CELL(n, x, y) ((u16 *)((u8 *)(&VRAM) + (n) * 0x800 + (y) * 64 + (x) * 2))

/* what a cell holds */
#define MAP_TILE(tile, palette) ((tile) | (palette) << 12)
/* the size of a screen map, in tiles */
#define MAP_SIZE(width, height) ((width) | (height) << 8)

/* REG_WINnH, REG_WINnV; the second one for sides that are computed */
#define WINDOW_RANGE(from, to)       ((from) << 8 | (to))
#define WINDOW_RANGE_BYTES(from, to) ((u8)(to) | (u8)(from) << 8)

#define BLEND_FULL 16
/* REG_BLDALPHA with computed weights, BLEND_FULL = all of it: of the layers of BLDCNT_TOP and of BLDCNT_BOT */
#define BLEND_WEIGHTS(top, bottom) ((u8)(top) | (u8)(bottom) << 8)

#define SCREEN_WIDTH  240
#define SCREEN_HEIGHT 160
#define SCREEN_TILE_WIDTH  30
#define SCREEN_TILE_HEIGHT 20
#define BG_MAP_WIDTH       32
#define BG_MAP_HEIGHT      32
#define FULL_WIDTH    WINDOW_RANGE(0, SCREEN_WIDTH) /* REG_WINnH */

/* a sprite's x or y counts up to 512 or 256: for places left of or above the screen */
#define OBJ_X(x) ((x) & 511)
#define OBJ_Y(y) ((y) & 255)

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
} __attribute__((packed));

#define SCREEN_POSITION(x, y) ((y) << 16 | (x))
/* the same with x computed first, which the compiler keeps to */
#define POSITION(x, y)                    ((x) | (y) << 16)
#define SCREEN_X(position)                ((u16)(position))
#define SCREEN_Y(position)                ((position) >> 16)
#define OBJ_TILE(tile, priority, palette) ((palette) << 12 | (priority) << 10 | (tile))
/* a place kept in sixteenths of a pixel, in pixels */
#define WHOLE_PIXELS(sixteenths) ((sixteenths) >> 4)
#define SCALE_ONE                256
/* AddScaledOamEntry */
#define OBJ_SCALE(x, y)                 ((u16)(y) << 16 | (x))
#define SCALE_ROTATION(scale, rotation) ((scale) << 16 | (rotation))
#define OBJ_TILE_PALETTE(tile, palette) ((tile) << 16 | (palette)) /* ObjAnimeInit */

#endif
