#ifndef GAME_LIST_CARD_PICTURE_H
#define GAME_LIST_CARD_PICTURE_H

#include "card_frames.h"
#include "sheets.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u16 SMALL_FRAME_PALETTES[][16]; /* by frame, a Token's at CARD_FRAME_PALETTE_TOKEN */

/* Loads a small picture with its colors and its frame's into the place that is not shown, and shows that place.
   LOAD_FRAME: more to load, after the frame's palette. One `palette` for both (it is narrower than what is stored
   in it) makes old_agbcc copy the second. */
#define LOAD_LIST_CARD_PICTURE(frame, LOAD_FRAME, pictures, palettes, number)                 \
    {                                                                                         \
        u16 palette;                                                                          \
        u32 tile;                                                                             \
        const u16 *pixels;                                                                    \
        u16 *to;                                                                              \
        s32 y;                                                                                \
        u32 x;                                                                                \
                                                                                              \
        CardListScreen.picture_place = ~((u32)CardListScreen.picture_place << 31 >> 31);      \
        palette = CardListScreen.picture_place ? 15 : 14;                                     \
        LOAD_PALETTES(OBJ_PALETTE(palette), SMALL_FRAME_PALETTES[frame], 1);                  \
        LOAD_FRAME;                                                                           \
        tile = LIST_TILE_CARD_PICTURE + (CardListScreen.picture_place ? 4 * 32 : 0);          \
        to = (u16 *)OBJ_TILE_ADDRESS(tile);                                                   \
        pixels = pictures[number];                                                            \
        palette = CardListScreen.picture_place ? 12 : 10;                                     \
        LOAD_PALETTES(OBJ_PALETTE(palette), palettes[number], 2);                             \
        for (y = 0; y < 4; y++) {                                                             \
            for (x = 0; x < 128; x++) *to++ = *pixels++ + ((palette << 12) + (palette << 4)); \
            to += 384;                                                                        \
        }                                                                                     \
    }

#endif
