#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/card_link_marks.h"

u32 GetFieldCursorPosition(u16 cursor);

#define FIND_MARK(cursor)                      \
    position = GetFieldCursorPosition(cursor); \
    x = SCREEN_X(position);                    \
    y = SCREEN_Y(position)
#define DRAW_MARK(tile) AddOamEntry(POSITION(x - 4, y - 3), OBJ_16x16, OBJ_TILE(tile, 1, 0))

#define MARK_BLOCKER(place)          \
    FIND_MARK(PlaceToCursor(place)); \
    DRAW_MARK(BLOCK_MARK_TILE)
#define MARK_CURSOR_BLOCKED()  \
    FIND_MARK(FIELD_CURSOR()); \
    DRAW_MARK(BLOCK_MARK_TILE)
#define MARK_LINKED(place, blocks)   \
    FIND_MARK(PlaceToCursor(place)); \
    tile = LINK_MARK_TILE;           \
    if (blocks) tile += 64;          \
    DRAW_MARK(tile);
#define MARK_CURSOR_LINKED()    \
    FIND_MARK(FIELD_CURSOR());  \
    tile = LINK_MARK_TILE;      \
    if (links) DRAW_MARK(tile); \
    if (blocks) {               \
        tile += 64;             \
        DRAW_MARK(tile);        \
    }
#define MARK_TARGET_AT(cursor)                 \
    position = GetFieldCursorPosition(cursor); \
    x = position & 0xFFFF;                     \
    y = SCREEN_Y(position);                    \
    tile = LINK_MARK_TILE;                     \
    if (blocks) tile += 64;                    \
    DRAW_MARK(tile);
#define MARK_TARGET(place)   MARK_TARGET_AT(PlaceToCursor(place))
#define MARK_CURSOR_TARGET() MARK_TARGET_AT(FIELD_CURSOR())

void DrawCardLinkMarksLayout1(void) {
    u16 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);
    s32 i;
    s32 blocks = 0;
    s32 links = 0;
    u32 position;
    u32 x;
    u16 y;
    s32 count;
    u16 tile;
    s32 j;

    DRAW_CARD_LINK_MARKS(blocks || links)
}
