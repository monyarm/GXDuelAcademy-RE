#include "global.h"
#include "structs/DuelFieldState.h"
#include "game/card_link_marks.h"
#include "structs/FieldView.h"

u32 GetPlacePositionLayout2(u16 cursor);

/* the marks are only drawn in the part of the field that is on the screen */
#define FIND_MARK(cursor)                       \
    position = GetPlacePositionLayout2(cursor); \
    x = SCREEN_X(position);                     \
    y = SCREEN_Y(position)
#define DRAW_MARK(tile) AddOamEntry(POSITION(x - 8, y), OBJ_16x16, OBJ_TILE(tile, 1, 0))

#define MARK_BLOCKER(place)              \
    {                                    \
        u8 blocker_place;                \
        FIND_MARK(PlaceToCursor(place)); \
        tile = BLOCK_MARK_TILE;          \
        blocker_place = place;           \
        DRAW_IF_ON_SCREEN(blocker_place) \
    }
/* in the middle view the player's Spell/Trap zones are 32 lower; the opponent's are not on the screen */
#define DRAW_IF_ON_SCREEN(place)                                             \
    switch (FieldView.view) {                                                \
        case FIELD_VIEW_LOWER:                                               \
            if (!((place) & LOCATION_PLAYER_BIT)) DRAW_MARK(tile);           \
            break;                                                           \
        case FIELD_VIEW_MIDDLE:                                              \
            if (((place) & LOCATION_PLAYER_BIT) && PLACE_ZONE(place)) break; \
            if ((place) & 1) y += 32;                                        \
            DRAW_MARK(tile);                                                 \
            break;                                                           \
        case FIELD_VIEW_UPPER:                                               \
            if ((place) & LOCATION_PLAYER_BIT) DRAW_MARK(tile);              \
            break;                                                           \
    }
#define CHECK_CURSOR_ON_SCREEN()                                   \
    shown = 1;                                                     \
    switch (FieldView.view) {                                      \
        case FIELD_VIEW_MIDDLE:                                    \
            break;                                                 \
        case FIELD_VIEW_LOWER:                                     \
            if (LOW_BYTE(place & LOCATION_PLAYER_BIT)) shown = 0;  \
            break;                                                 \
        case FIELD_VIEW_UPPER:                                     \
            if (!LOW_BYTE(place & LOCATION_PLAYER_BIT)) shown = 0; \
            break;                                                 \
    }
#define MARK_CURSOR_BLOCKED()  \
    FIND_MARK(FIELD_CURSOR()); \
    tile = BLOCK_MARK_TILE;    \
    CHECK_CURSOR_ON_SCREEN()   \
    if (shown) DRAW_MARK(tile)
#define MARK_LINKED(place, blocks)                            \
    position = GetPlacePositionLayout2(PlaceToCursor(place)); \
    tile = LINK_MARK_TILE;                                    \
    if (blocks) tile += 64;                                   \
    x = SCREEN_X(position);                                   \
    y = SCREEN_Y(position);                                   \
    DRAW_IF_ON_SCREEN(zone)
#define MARK_CURSOR_LINKED()                            \
    position = GetPlacePositionLayout2(FIELD_CURSOR()); \
    tile = LINK_MARK_TILE;                              \
    x = SCREEN_X(position);                             \
    y = SCREEN_Y(position);                             \
    CHECK_CURSOR_ON_SCREEN()                            \
    if (shown) {                                        \
        if (links) {                                    \
            if (blocks) x += 8;                         \
            DRAW_MARK(tile);                            \
        }                                               \
        if (blocks) {                                   \
            if (links) x -= 16;                         \
            tile += 64;                                 \
            DRAW_MARK(tile);                            \
        }                                               \
    }
#define MARK_TARGET(place)                            \
    FIND_MARK(PlaceToCursor(place));                  \
    tile = LINK_MARK_TILE;                            \
    if (blocks) tile += 64;                           \
    switch (FieldView.view) {                         \
        case FIELD_VIEW_MIDDLE:                       \
            break;                                    \
        case FIELD_VIEW_LOWER:                        \
            if (zone & LOCATION_PLAYER_BIT) break;    \
            DRAW_MARK(tile);                          \
            break;                                    \
        case FIELD_VIEW_UPPER:                        \
            if (!(zone & LOCATION_PLAYER_BIT)) break; \
            DRAW_MARK(tile);                          \
            break;                                    \
    }
#define MARK_CURSOR_TARGET()                            \
    position = GetPlacePositionLayout2(FIELD_CURSOR()); \
    tile = LINK_MARK_TILE;                              \
    x = SCREEN_X(position);                             \
    y = SCREEN_Y(position);                             \
    CHECK_CURSOR_ON_SCREEN()                            \
    if (shown) {                                        \
        if (blocks) tile += 64;                         \
        DRAW_MARK(tile);                                \
    }

void DrawCardLinkMarksLayout2(void) {
    u16 place = GetCursorPlace();
    s32 location = GetCardAtPlace(place);
    s32 i;
    s32 blocks = 0;
    s32 links = 0;
    u32 position;
    s32 x;
    s32 y;
    s32 count;
    u16 tile;
    s32 j;
    s32 shown;

    DRAW_CARD_LINK_MARKS(blocks || links)
}
