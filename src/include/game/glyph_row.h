#ifndef GAME_GLYPH_ROW_H
#define GAME_GLYPH_ROW_H

#include "structs/TextState.h"

/* these two set the canvas pixel at column, line of the tile at tile_x, tile_y */
#define PUT_CANVAS_PIXEL_4BPP(color)                                                                   \
    {                                                                                                  \
        pixel = TextState.pixels + (tile_x + TextState.width * tile_y) * 64 + (column / 2 + line * 4); \
                                                                                                       \
        *pixel = ((color) & 15) << (column & 1) * 4 | (*pixel & 15 << ((column + 1) & 1) * 4);         \
    }
#define PUT_CANVAS_PIXEL_8BPP(color)                       \
    {                                                      \
        u8 *pixels = TextState.pixels;                     \
        s32 place = column + line * 8;                     \
                                                           \
        place += (tile_x + TextState.width * tile_y) * 64; \
        pixels[place] = color;                             \
    }

/* a row of a glyph from column, line of the tile at tile_x, tile_y; `is_set` tests pixel i, `next` goes on to the
   pixel after it */
#define DRAW_GLYPH_ROW(count, is_set, next, put) \
    for (i = 0; i < count; i++) {                \
        if (is_set) put(color);                  \
        column++;                                \
        next;                                    \
        if (column > 7) {                        \
            column = 0;                          \
            tile_x++;                            \
        }                                        \
    }

/* draws a row of a glyph, a bit per pixel from the top one of a `type`, a pixel wider on both sides: its outline */
#define DEFINE_DRAW_GLYPH_ROW_OUTLINE(name, type, size)                                    \
    void name(type bits, s32 x, s32 y, s32 color) {                                        \
        s32 column, line, tile_x, tile_y, i;                                               \
        u8 *pixel;                                                                         \
        u32 mask = bits;                                                                   \
                                                                                           \
        x--;                                                                               \
        column = x & 7;                                                                    \
        line = y & 7;                                                                      \
        tile_x = x >> 3;                                                                   \
        tile_y = y >> 3;                                                                   \
        mask |= mask << 1 | mask << 2;                                                     \
        if (TextState.pixels_4bpp) {                                                       \
            DRAW_GLYPH_ROW(size + 2, 1 << (size + 1) >> i & mask, , PUT_CANVAS_PIXEL_4BPP) \
        } else {                                                                           \
            DRAW_GLYPH_ROW(size + 2, 1 << (size + 1) >> i & mask, , PUT_CANVAS_PIXEL_8BPP) \
        }                                                                                  \
    }

/* goes to a pixel anywhere on the canvas */
#define GO_TO_CANVAS_PIXEL(x, y) \
    tile_x = (x) >> 3;           \
    tile_y = (y) >> 3;           \
    column = (x) & 7;            \
    line = (y) & 7

/* sets a pixel anywhere on the canvas */
#define SET_CANVAS_PIXEL_8BPP(x, y, color)                         \
    {                                                              \
        u8 *pixels = TextState.pixels;                             \
        s32 place = ((x) & 7) + ((y) & 7) * 8;                     \
                                                                   \
        place += (((x) >> 3) + TextState.width * ((y) >> 3)) * 64; \
        pixels[place] = color;                                     \
    }

/* draws a row of a glyph, a bit per pixel, and its shadow, whose color is in the high four bits, a pixel right and
   below; `loop` counts i over the pixels. A canvas of 4-bit tiles gets each pixel a line lower than the one before it */
#define DEFINE_DRAW_GLYPH_ROW_SHADOW(name, type, size, loop)        \
    void name(type bits, s32 x, s32 y, u8 color) {                  \
        s32 ink = color & 0xF;                                      \
        s32 shadow = (color & 0xF0) >> 4;                           \
        s32 column, line, tile_x, tile_y, i;                        \
        u8 *pixel;                                                  \
                                                                    \
        if (TextState.pixels_4bpp) {                                \
            loop {                                                  \
                if (1 << (size - 1) >> i & bits) {                  \
                    GO_TO_CANVAS_PIXEL(x + i + 1, y + i + 1);       \
                    PUT_CANVAS_PIXEL_4BPP(shadow)                   \
                    GO_TO_CANVAS_PIXEL(x + i, y + i);               \
                    PUT_CANVAS_PIXEL_4BPP(ink)                      \
                }                                                   \
            }                                                       \
        } else {                                                    \
            loop {                                                  \
                if (1 << (size - 1) >> i & bits) {                  \
                    SET_CANVAS_PIXEL_8BPP(x + i + 1, y + 1, shadow) \
                    SET_CANVAS_PIXEL_8BPP(x + i, y, ink)            \
                }                                                   \
            }                                                       \
        }                                                           \
    }

#endif
