#ifndef GAME_FIELD_STAMP_H
#define GAME_FIELD_STAMP_H

#include "global.h"
#include "game/duel.h"

/* The cards of the duel field are pieces of its BG map, one set for each layout of the field (a, b, c;
   field_stamps.json). A stamp is a zone with what lies in it. */

/* where a zone is in the map */
struct FieldArea
{
    u16 offset;
    u8 width;
    u8 height;
};

#define FIELD_AREAS 15 /* for each player */

extern const struct FieldArea field_a_areas[], field_b_areas[], field_c_areas[];
/* by player and stamp: bits 0-9 the piece's place in the pieces, 10 and 11 mirrored, 12-15 the area */
extern const u16 field_a_map[2][55], field_b_map[2][55], field_c_map[2][55];
/* a tile each: column and row in the area (u8), map entry (u16) */
extern const u16 field_a_pieces[], field_c_pieces[];
extern const u16 *const field_b_piece_ptrs[2];

#define STAMP_FLIP_X 0x400
#define STAMP_FLIP_Y 0x800
#define STAMP_FLIP   (STAMP_FLIP_X | STAMP_FLIP_Y)

#define FIELD_MAP        ((u16 *)&VRAM + 0x400)
#define FIELD_FIRST_TILE 208

void FastClearMemory(void *dst, u32 size);

/* the two ways the original clears a row */
#define CLEAR_ROW_AT_ONCE            \
    FastClearMemory(map, width * 2); \
    map += 32;
#define CLEAR_ROW_BY_CELL                                  \
    u16 *next = map + 32;                                  \
    s32 column;                                            \
                                                           \
    for (column = 0; column < width; column++) *map++ = 0; \
    map = next;

#define DEFINE_CLEAR_STAMP(name, mode, clear_row)                          \
    void name(u8 side, u16 stamp) {                                        \
        u32 place = field_##mode##_map[side][stamp] >> 12;                 \
        const struct FieldArea *areas = field_##mode##_areas;              \
        const struct FieldArea *area = &areas[side * FIELD_AREAS + place]; \
        u8 width = area->width;                                            \
        u8 height = area->height;                                          \
        u16 *map = FIELD_MAP + area->offset;                               \
        s32 row;                                                           \
                                                                           \
        for (row = 0; row < height; row++) {                               \
            clear_row                                                      \
        }                                                                  \
    }

/* pieces of `small` tiles for the piles (stamps 0-19) and of `large` tiles for the other zones */
#define DEFINE_DRAW_STAMP(name, mode, small, large, change_palette)                             \
    void name(u8 side, u16 stamp, u8 palette) {                                                 \
        u16 *map = FIELD_MAP;                                                                   \
        u32 entry = field_##mode##_map[side][stamp];                                            \
        u32 number = entry & ~STAMP_FLIP & 0xFFFF;                                              \
        u32 place = number >> 12;                                                               \
        const u16 *piece = &field_##mode##_pieces[number & 0x3FF];                              \
        s32 flip = entry & STAMP_FLIP;                                                          \
        s32 count = large;                                                                      \
        s32 i;                                                                                  \
        const struct FieldArea *areas;                                                          \
                                                                                                \
        if (stamp <= 19) count = small;                                                         \
        change_palette;                                                                         \
        areas = field_##mode##_areas;                                                           \
        map += AREA.offset;                                                                     \
        for (i = 0; i < count; i++) {                                                           \
            u8 x = *(const u8 *)piece;                                                          \
            u8 y = *piece++ >> 8;                                                               \
            s32 cell = x | y << 5;                                                              \
            u16 tile = *piece;                                                                  \
                                                                                                \
            switch (flip) {                                                                     \
                case STAMP_FLIP_X:                                                              \
                    map[(u16)(AREA.width - 1 - x | y << 5)] = FLIPPED_TILE;                     \
                    break;                                                                      \
                case STAMP_FLIP_Y:                                                              \
                    map[(u16)(x | (AREA.height - 1 - y) << 5)] = FLIPPED_TILE;                  \
                    break;                                                                      \
                case STAMP_FLIP:                                                                \
                    map[(u16)(AREA.width - 1 - x | (AREA.height - 1 - y) << 5)] = FLIPPED_TILE; \
                    break;                                                                      \
                case 0:                                                                         \
                    map[cell] = tile + FIELD_FIRST_TILE | (palette >> 4) << 12;                 \
                    break;                                                                      \
            }                                                                                   \
            piece++;                                                                            \
        }                                                                                       \
    }
#define AREA         areas[side * FIELD_AREAS + place]
#define FLIPPED_TILE (tile ^ flip) + FIELD_FIRST_TILE | (palette >> 4) << 12

#define FRAME_PALETTE (frame == CARD_FRAME_TOKEN ? 0 : (frame + 1) << 4)
#define SHOW_STAMP(mode, number, palette)                     \
    if (state & 0x80) DrawStamp##mode(side, number, palette); \
    else ClearStamp##mode(side, number)

/* a card in the field layout `mode`, or an empty place; `state` as DrawFieldCell takes it */
#define DEFINE_DRAW_FIELD_CELL(mode, closed_palette)                                              \
    void DrawStamp##mode(u8 side, u16 stamp, u8 palette);                                         \
    void ClearStamp##mode(u8 side, u16 stamp);                                                    \
                                                                                                  \
    void DrawFieldCell##mode(u8 place, u8 row, u8 state) {                                        \
        s32 column = place;                                                                       \
        u8 mirrored;                                                                              \
        s32 bits = state;                                                                         \
        u8 frame = (u8)bits >> 4 & 7;                                                             \
        u8 pile_height = (state >> 2) & 3;                                                        \
        u8 defense = (state >> 1) & 1;                                                            \
        u8 face_up = state & 1;                                                                   \
        u8 side = row >> 1;                                                                       \
                                                                                                  \
        if (row > 1) {                                                                            \
            if (8 - column >= 0) mirrored = 8 - column;                                           \
            else mirrored = column - 8;                                                           \
            column = mirrored;                                                                    \
        }                                                                                         \
        switch (((row & 2) >> 1) ^ (row & 1)) {                                                   \
            case 0: /* the row of the Spell & Trap Zones, with the Fusion Deck and the Deck */    \
                switch (column) {                                                                 \
                    case 1:                                                                       \
                        SHOW_STAMP(mode, pile_height + 15, 0x30);                                 \
                        break;                                                                    \
                    case 7:                                                                       \
                        SHOW_STAMP(mode, face_up * 3 + pile_height, FRAME_PALETTE);               \
                        break;                                                                    \
                    default:                                                                      \
                        SHOW_STAMP(mode, (u16)(column + face_up * 5 + 38), FRAME_PALETTE);        \
                        break;                                                                    \
                }                                                                                 \
                break;                                                                            \
            case 1: /* the row of the monsters */                                                 \
                switch (column) {                                                                 \
                    case 1:                                                                       \
                        SHOW_STAMP(mode, face_up + 18, 0x50);                                     \
                        break;                                                                    \
                    case 7:                                                                       \
                        SHOW_STAMP(mode, pile_height + 6, FRAME_PALETTE);                         \
                        break;                                                                    \
                    case 8:                                                                       \
                        SHOW_STAMP(mode, face_up * 3 + 9 + pile_height, FRAME_PALETTE);           \
                        break;                                                                    \
                    default:                                                                      \
                        if (frame == CARD_FRAME_CLOSED_ZONE) {                                    \
                            SHOW_STAMP(mode, (u16)(column + 48), closed_palette);                 \
                        } else {                                                                  \
                            SHOW_STAMP(mode, (u16)(face_up * 5 + 20 + defense * 10 + column - 2), \
                                       FRAME_PALETTE);                                            \
                        }                                                                         \
                        break;                                                                    \
                }                                                                                 \
                break;                                                                            \
        }                                                                                         \
    }

#endif
