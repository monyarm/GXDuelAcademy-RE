#include "global.h"
#include "game/duel_tiles.h"
#include "game/gfx.h"
#include "structs/LinkMatch.h"
#include "video.h"

void AddFlippedOamEntry(u32 position, u16 shape, u16 tile, u16 flip);

#define TILE_CORNER   (DUEL_TILE_BANNER + 0)
#define TILE_YOU      (DUEL_TILE_BANNER + 4)
#define TILE_DRAWN    (DUEL_TILE_BANNER + 0x42)
#define TILE_OPPONENT (DUEL_TILE_BANNER + 0x44)
#define TILE_MIDDLE   (DUEL_TILE_BANNER + 0x80)
#define TILE_WON      (DUEL_TILE_BANNER + 0x180)
#define TILE_LOST     (DUEL_TILE_BANNER + 0x182)

/* 512 is twice the height sprites wrap around at; without it a raised one would have a negative y */
#define ROW(y) ((y) + 512 - raised)
#define DRAW_MARKS(own, opponents)                                \
    AddOamEntry(POSITION(i * 11 + 101, ROW(54)), OBJ_16x16, own); \
    AddOamEntry(POSITION(i * 11 + 101, ROW(66)), OBJ_16x16, opponents)
/* the marks of duel `i` of the match */
#define DRAW_DUEL(result)                       \
    switch (result) {                           \
        case DUEL_WON:                          \
            DRAW_MARKS(TILE_WON, TILE_LOST);    \
            break;                              \
        case DUEL_LOST:                         \
            DRAW_MARKS(TILE_LOST, TILE_WON);    \
            break;                              \
        case DUEL_DRAWN:                        \
            DRAW_MARKS(TILE_DRAWN, TILE_DRAWN); \
            break;                              \
    }

/* the box with the results of the match's duels, `raised` pixels above its place; `result` is the last duel's */
void DrawMatchResultSprites(s16 raised, DuelResult16 result) {
    s32 i;

    for (i = 0; i < 3; i++) {
        AddOamEntry(POSITION(i * 32 + 72, ROW(40)), OBJ_32x16, i * 4 + TILE_YOU);
        AddOamEntry(POSITION(i * 32 + 72, ROW(81)), OBJ_32x16, i * 4 + TILE_OPPONENT);
    }
    for (i = 0; i < LinkMatch.duel_count; i++) DRAW_DUEL(LinkMatch.results[i]);
    DRAW_DUEL(result);
    AddOamEntry(POSITION(88, ROW(36)), OBJ_32x64, TILE_MIDDLE);
    AddFlippedOamEntry(POSITION(120, ROW(36)), OBJ_32x64, TILE_MIDDLE, OBJ_ATTR1_HFLIP);
    for (i = 0; i < 2; i++) {
        s32 row = i * 40 + 32 + 512;
        AddOamEntry(POSITION(72, row - raised), OBJ_16x32, TILE_CORNER);
        AddFlippedOamEntry(POSITION(152, row - raised), OBJ_16x32, TILE_CORNER, OBJ_ATTR1_HFLIP);
    }
}
