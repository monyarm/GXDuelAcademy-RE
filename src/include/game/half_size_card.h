#ifndef GAME_HALF_SIZE_CARD_H
#define GAME_HALF_SIZE_CARD_H

#include "global.h"

/* a card's picture at half its size: 5x5 tiles, each made of every other pixel of four tiles of the picture */

extern const u16 card_bitmaps[][80 * 80 / 2];

u16 CardIdToNumber(u16 id);

/* in halfwords, of 256-color tiles */
#define PICTURE_TILE     32
#define PICTURE_TILE_ROW (10 * PICTURE_TILE)

/* the first four tiles of the picture */
#define HALF_SIZE_CARD_LOCALS(number, tiles)           \
    const u16 *left = card_bitmaps[number];            \
    const u16 *right = left + PICTURE_TILE;            \
    const u16 *left_below = left + PICTURE_TILE_ROW;   \
    const u16 *right_below = right + PICTURE_TILE_ROW; \
    u16 *out = tiles;                                  \
    u32 j, i, y, n

/* 4 pixels of a row of 8 */
#define HALVE_ROW(pixels, SHADE)                             \
    for (n = 0; n < 2; n++) {                                \
        *out = HALFWORD(SHADE(pixels[0]), SHADE(pixels[1])); \
        pixels += 2;                                         \
        out++;                                               \
    }

/* two tiles next to each other, without every other row */
#define HALVE_TILES(left, right, SHADE) \
    for (y = 0; y < 4; y++) {           \
        HALVE_ROW(left, SHADE)          \
        HALVE_ROW(right, SHADE)         \
        left += 4;                      \
        right += 4;                     \
    }

/* `SHADE(pixel)` is the color to draw for one of the picture's; `color` is added to it */
#define DRAW_HALF_SIZE_CARD(color, is_obj, SHADE)                    \
    for (i = 0; i < 5; i++) {                                        \
        u16 *first = out;                                            \
                                                                     \
        for (j = 0; j < 5; j++) {                                    \
            HALVE_TILES(left, right, SHADE)                          \
            HALVE_TILES(left_below, right_below, SHADE)              \
            left += PICTURE_TILE;                                    \
            right += PICTURE_TILE;                                   \
            left_below += PICTURE_TILE;                              \
            right_below += PICTURE_TILE;                             \
        }                                                            \
        if (color) {                                                 \
            for (y = 0; y < 5 * 32; y++) {                           \
                *first = (*first & 0x3F3F) + HALFWORD(color, color); \
                first++;                                             \
            }                                                        \
        }                                                            \
        if (is_obj == 1) out += (16 - 5) * 32; /* 2D mapping */      \
        left += PICTURE_TILE_ROW;                                    \
        right += PICTURE_TILE_ROW;                                   \
        left_below += PICTURE_TILE_ROW;                              \
        right_below += PICTURE_TILE_ROW;                             \
    }

#endif
