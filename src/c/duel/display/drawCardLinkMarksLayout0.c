#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/card_link_marks.h"
#include "structs/FieldPosition.h"

/* each row has its own size of the mark */
#define FIND_MARK_AT(column, row, base)   \
    x = field_positions_6[row][column].x; \
    y = field_positions_6[row][column].y; \
    tile = (base) + 6 - (row) * 2
#define FIND_MARK(place_, base)     \
    cursor = PlaceToCursor(place_); \
    FIND_MARK_AT(LOW_BYTE(cursor), HIGH_BYTE(cursor) - 1, base)
#define FIND_CURSOR_MARK(base) FIND_MARK_AT(DuelFieldState.cursor_column, DuelFieldState.cursor_row - 1, base)
#define DRAW_MARK(tile)        AddOamEntry(POSITION(x, y), OBJ_16x16, OBJ_TILE(tile, 1, 0))

#define MARK_BLOCKER(place)            \
    FIND_MARK(place, BLOCK_MARK_TILE); \
    DRAW_MARK(tile)
#define MARK_CURSOR_BLOCKED()          \
    FIND_CURSOR_MARK(BLOCK_MARK_TILE); \
    DRAW_MARK(tile)
#define MARK_LINKED(place, blocks)    \
    FIND_MARK(place, LINK_MARK_TILE); \
    if (blocks) tile += 64;           \
    DRAW_MARK(tile);
#define MARK_CURSOR_LINKED()          \
    FIND_CURSOR_MARK(LINK_MARK_TILE); \
    if (links) DRAW_MARK(tile);       \
    if (blocks) {                     \
        tile += 64;                   \
        DRAW_MARK(tile);              \
    }
#define MARK_TARGET(place)            \
    FIND_MARK(place, LINK_MARK_TILE); \
    if (blocks) tile += 64;           \
    DRAW_MARK(tile);
#define MARK_CURSOR_TARGET()          \
    FIND_CURSOR_MARK(LINK_MARK_TILE); \
    if (blocks) tile += 64;           \
    DRAW_MARK(tile);

void DrawCardLinkMarksLayout0(void) {
    u16 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);
    s32 i;
    s32 blocks = 0;
    s32 links = 0;
    u16 cursor;
    u16 x;
    u16 y;
    s32 count;
    u16 tile;
    s32 j;

    DRAW_CARD_LINK_MARKS(links || blocks)
}
