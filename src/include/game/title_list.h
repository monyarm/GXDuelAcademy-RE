#ifndef GAME_TITLE_LIST_H
#define GAME_TITLE_LIST_H

#include "video.h"
#include "structs/TimedDuelScreen.h"

void AddOamEntry(u32 position, enum ObjShape size, u16 tile);

/* The lists of the timed duels' tiers and of the puzzle levels: five rows of a title, 32 x 2 tiles of BG
   text, the first 6 pieces of which are also drawn as sprites while a row moves. */

/* a title's part of the screen map: its 64 tiles in order */
#define DEFINE_DRAW_TITLE_MAP(name)               \
    void name(u16 *map, u16 number) {             \
        u16 tile = number * 64 + 90;              \
        s32 i;                                    \
                                                  \
        for (i = 0; i < 64; i++) *map++ = tile++; \
    }

/* the chosen title as sprites, with how many of its duels are won */
#define DEFINE_DRAW_TITLE(name, draw_count)                                                              \
    void name(u16 y, u16 number) {                                                                       \
        s32 i;                                                                                           \
                                                                                                         \
        draw_count(184, y + 10, number);                                                                 \
        for (i = 0; i < 6; i++) AddOamEntry(POSITION(i * 32, y + 8), OBJ_32x16, (i * 4 + 256) | 0xF400); \
    }

#endif
