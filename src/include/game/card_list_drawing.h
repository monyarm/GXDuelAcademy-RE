#ifndef GAME_CARD_LIST_DRAWING_H
#define GAME_CARD_LIST_DRAWING_H

/* the screen map cells of the two lists: rows of small cards, or a row of text a card */

#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/CardStats.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void CopyCardListMaps(void);
void FastClearMemory(void *dst, u32 size);
u16 GetCardListCard(u32 list, u32 entry);

/* the lists take these rows of the map */
#define FIRST_ROW 4
#define MAP_ROWS  10

/* a small card is 2x2 tiles in the colour of its kind: the monsters by category, then Spells and Traps */
#define CARD_PICTURE_TILE(kind) ((kind) * 2 + 118)
#define CARD_PICTURE_PITCH      12
#define CARD_PICTURE_PALETTE    10

static inline u16 *ListMapCell(s32 x, s32 y) {
    return CardListScreen.bg_maps[1][0] + (y * 32 + x);
}

/* the cells left of the pictures */
#define CLEAR_LEFT_SIDE()                  \
    size = x * 2;                          \
    map = ListMapCell(0, FIRST_ROW);       \
    for (row = 0; row < MAP_ROWS; row++) { \
        FastClearMemory(map, size);        \
        map += 32;                         \
    }

/* `choose_x` sets the first column or returns when the view does not show the list; an empty list gets its text from
   `draw_names` */
#define DEFINE_DRAW_LIST_PICTURES(name, number, choose_x, draw_names)                                        \
    void name(void) {                                                                                        \
        struct CardListHalf *list = &CardListData.lists[number];                                             \
        u32 group = list->group;                                                                             \
        s32 is_end = 0;                                                                                      \
        s32 x = 1;                                                                                           \
        u16 *map;                                                                                            \
        s32 row, column, size, y;                                                                            \
                                                                                                             \
        choose_x;                                                                                            \
        if (CardListData.lists[number].group_counts[CardListData.lists[number].group] == 0) {                \
            draw_names();                                                                                    \
            return;                                                                                          \
        }                                                                                                    \
        for (row = 0; row < MAP_ROWS / 2; row++) {                                                           \
            s32 left = x + FIRST_ROW * 32;                                                                   \
                                                                                                             \
            map = CardListScreen.bg_maps[1][0];                                                              \
            map += row * 2 * 32 + left;                                                                      \
            if (is_end) {                                                                                    \
                FastClearMemory(map, CARDS_IN_ROW(28, 36, 56, ));                                            \
                map += 32;                                                                                   \
                FastClearMemory(map, CARDS_IN_ROW(28, 36, 56, ));                                            \
            } else {                                                                                         \
                for (column = 0; CARDS_IN_ROW(7, 9, 14, ) > column; column++) {                              \
                    s32 entry = CardListScreen.scroll[number].top + row * CARDS_IN_ROW(7, 9, 14, ) + column; \
                                                                                                             \
                    if (entry >= list->group_counts[group]) {                                                \
                        map[0] = 0;                                                                          \
                        map[1] = 0;                                                                          \
                        map[32] = 0;                                                                         \
                        map[33] = 0;                                                                         \
                        map += 2;                                                                            \
                        is_end = 1;                                                                          \
                    } else {                                                                                 \
                        u16 card = GetCardListCard(number, list->groups[group][entry]);                      \
                        u32 tile;                                                                            \
                                                                                                             \
                        switch (CARD_STATS_RACE(card_stats[card])) {                                         \
                            case TYPE_SPELL:                                                                 \
                                tile = CARD_PICTURE_TILE(4);                                                 \
                                break;                                                                       \
                            case TYPE_TRAP:                                                                  \
                                tile = CARD_PICTURE_TILE(5);                                                 \
                                break;                                                                       \
                            default:                                                                         \
                                tile = CARD_PICTURE_TILE(CARD_STATS_CATEGORY(card_stats[card]));             \
                                break;                                                                       \
                        }                                                                                    \
                        tile |= CARD_PICTURE_PALETTE << 12;                                                  \
                        map[0] = tile;                                                                       \
                        map[1] = tile + 1;                                                                   \
                        map[32] = tile + CARD_PICTURE_PITCH;                                                 \
                        map[33] = tile + CARD_PICTURE_PITCH + 1;                                             \
                        map += 2;                                                                            \
                    }                                                                                        \
                }                                                                                            \
            }                                                                                                \
        }                                                                                                    \
        if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;                   \
    }

/* a card's name and numbers are two rows of 29 tiles; six cards have tiles, used in a ring as the list scrolls */
#define NAME_TILES (2 * 29)

#define PLACE_NAME_TILES(tile)                   \
    for (n = 0; n < width; n++) *map++ = tile++; \
    tile += 29 - width;                          \
    map += 32 - width;                           \
    for (n = 0; n < width; n++) *map++ = tile++; \
    map += 32 - width

/* `choose_place` sets the first column and the width or returns when the view does not show the list; an empty list
   shows only its text, in the third row */
#define DEFINE_PLACE_LIST_NAMES(name, number, first_tile, choose_place)                                    \
    void name(void) {                                                                                      \
        struct CardListHalf *list = &CardListData.lists[number];                                           \
        u16 rows = 5;                                                                                      \
        s32 x = 0;                                                                                         \
        s32 width = 29;                                                                                    \
        u16 *map;                                                                                          \
        s32 n;                                                                                             \
        s32 i;                                                                                             \
        u32 tile;                                                                                          \
                                                                                                           \
        choose_place;                                                                                      \
        if (CardListScreen.scroll[number].drawing_names) rows = CardListScreen.scroll[number].names_drawn; \
        if (rows > list->group_counts[list->group]) rows = list->group_counts[list->group];                \
        map = CardListScreen.bg_maps[1][0];                                                                \
        map += x + FIRST_ROW * 32;                                                                         \
        for (i = 0; i < MAP_ROWS / 2; i++) {                                                               \
            if (i >= rows) {                                                                               \
                CallsFastClearMemory(map, width * 2);                                                      \
                map += 32;                                                                                 \
                CallsFastClearMemory(map, width * 2);                                                      \
                map += 32;                                                                                 \
            } else {                                                                                       \
                tile = (s32)(i + CardListScreen.scroll[number].top) % 6 * NAME_TILES + first_tile;         \
                PLACE_NAME_TILES(tile);                                                                    \
            }                                                                                              \
        }                                                                                                  \
        if (list->group_counts[list->group] == 0) {                                                        \
            map = CardListScreen.bg_maps[1][0];                                                            \
            map += x + (FIRST_ROW + 4) * 32;                                                               \
            tile = first_tile + 2 * NAME_TILES;                                                            \
            PLACE_NAME_TILES(tile);                                                                        \
        }                                                                                                  \
        if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;                 \
    }

#endif
