#ifndef GAME_GLYPH_TILES_H
#define GAME_GLYPH_TILES_H

#include "structs/TextState.h"

extern const s32 font_desc_height[2][2];
extern const s32 font_desc_width[2][2];
void DrawGlyphRowOnTiles(u32 *tiles, s32 x, s32 shift, const u16 *glyph, u32 color);

/* where a character goes, in pixels from the first tile */
#define GLYPH_POSITION(x, y) ((u8)(x) | (u8)(y) << 8)
void DrawAsciiGlyphOnMap(u16 tile, u16 position, u32 color, u32 character);
void DrawSjisGlyphOnMap(u16 tile, u16 position, u32 color, u32 character);

#define MAP_TILE(tile) ((u32 *)((u8 *)&VRAM + 0x4000 + (tile) * 32))

/* draws a character straight on BG tiles, `position` pixels (x | y << 8) from the first; TextState.width is the
   number of tiles in a row (an s16 `stride` makes old_agbcc narrow it only where it is used) */
#define DEFINE_DRAW_GLYPH_ON_TILES(name, ascii, size, index, shift)                               \
    void name(u16 tile, u16 position, u32 color, u32 character) {                                 \
        s32 height = font_desc_height[ascii][TextState.large];                                    \
        s32 value = size[ascii][TextState.large];                                                 \
        s32 x = (u8)position;                                                                     \
        s32 y = position >> 8;                                                                    \
        s32 column = x / 8;                                                                       \
        s32 row = y / 8;                                                                          \
        u32 first = tile + column;                                                                \
        s16 stride = TextState.width;                                                             \
        const u16 *glyph = (const u16 *)(font_desc_glyphs[ascii][TextState.large] + (index) * 2); \
        u32 *top = MAP_TILE(first + row * stride);                                                \
        u32 *line;                                                                                \
        s32 i;                                                                                    \
                                                                                                  \
        x -= column * 8;                                                                          \
        y -= row * 8;                                                                             \
        line = top + y;                                                                           \
        for (i = 0; i < height; i++) {                                                            \
            DrawGlyphRowOnTiles(line, x, shift, glyph, color);                                    \
            y++;                                                                                  \
            if (y > 7) {                                                                          \
                line = MAP_TILE(tile + column + (row + 1) * TextState.width);                     \
                y = 0;                                                                            \
            } else {                                                                              \
                line++;                                                                           \
            }                                                                                     \
            glyph++;                                                                              \
        }                                                                                         \
    }

#endif
