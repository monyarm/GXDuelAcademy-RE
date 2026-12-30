#include "global.h"
#include "card_types.h"
#include "game/card.h"
#include "game/card_list.h"
#include "game/card_list_drawing.h"
#include "game/card_list_tiles.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/CardStats.h"
#include "video.h"

s32 FindRowOfCard(u32 list, u32 group, u32 card);

/* from the end of a line in the left half of the 64 cells wide map to its other end in the right half */
#define NEXT_MAP_HALF (BG_MAP_WIDTH * BG_MAP_HEIGHT - BG_MAP_WIDTH)
/* the eighths of a pixel a card moves in each of the 8 frames to get `cells` small cards further */
#define CARD_STEP(cells) ((cells) << 4)

static inline s32 CardsInRow(void) {
    return CARDS_IN_ROW(7, 9, 14, );
}

/* the lower half of a name of which the first `width` tiles, up to `tile`, are placed */
static inline u16 TileBelow(s32 tile, s32 width) {
    return tile + CHOSEN_NAME_WIDTH - width;
}

/* a list that shows pictures: the card starts or ends in the middle when its place is not on the screen; the place in
   the other list is looked up with this list's scroll position too */
#define PLACE_ON_SCREEN(place)                              \
    if (place >= 0) {                                       \
        place -= CardListScreen.scroll[list].top;           \
        if (place < 0 || place >= shown) place = shown / 2; \
    } else place = shown / 2

/* a row of the card's name and numbers */
#define PUT_NAME_ROW()                        \
    for (i = 0; i < width; i++) {             \
        s32 wrap = 0;                         \
                                              \
        if (x + i > 31) wrap = NEXT_MAP_HALF; \
        map[wrap] = tile++;                   \
        map++;                                \
    }

/* draws the card that leaves `list` on a background of its own, which MoveFlyingCard then moves to the other list */
void StartCardFlight(u16 list, u16 card) {
    s32 other = OTHER_LIST_OF(list);
    struct CardListHalf *half = &CardListData.lists[list];
    struct CardListHalf *other_half = &CardListData.lists[other];
    s32 from = FindRowOfCard(list, half->group, card);
    s32 to = FindRowOfCard(other, other_half->group, card);
    u16 x = 0;
    u16 *map;
    u16 tile;

    REG_BG1CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(3) | BGCNT_REG_64x32;
    REG_BG1HOFS = 0;
    REG_BG1VOFS = 0;
    CardListScreen.card_motion = (CardListScreen.card_motion & ~CARD_FLYING_MASK) | CARD_FLYING;
    CardListScreen.flight_speed_x = 0;
    if (list == 1) {
        CardListScreen.flight_speed_x = CARD_FLIGHT_BACK;
        x = SCREEN_WIDTH;
    }
    switch (CardListScreen.view) {
        case LIST_VIEW_FIRST:
            CardListScreen.flight_speed_x |= SCREEN_WIDTH;
            break;
        case LIST_VIEW_SECOND:
            CardListScreen.flight_speed_x |= SCREEN_WIDTH;
            x = (x + 512 - SCREEN_WIDTH) % 512;
            break;
        case LIST_VIEW_BOTH:
            CardListScreen.flight_speed_x |= SCREEN_WIDTH / 2;
            x /= 2;
            break;
    }
    x /= 8;
    if (CardListScreen.scroll[CardListData.active_list].as_pictures) {
        s32 per_row = CardsInRow();
        u16 shown = per_row * 5;
        u16 column_from, column_to, row_from, row_to;
        u16 direction;

        PLACE_ON_SCREEN(from);
        PLACE_ON_SCREEN(to);
        column_from = from % per_row;
        column_to = to % per_row;
        direction = 1;
        if (list == 1) direction = -1;
        CardListScreen.flight_speed_x += (column_to - column_from) * CARD_STEP(direction);
        row_from = from / per_row;
        row_to = to / per_row;
        if (row_to > row_from) CardListScreen.flight_speed_y = CARD_STEP(row_to - row_from);
        else CardListScreen.flight_speed_y = CARD_STEP(row_from - row_to) | CARD_FLIGHT_BACK;
        if (CardListScreen.view != LIST_VIEW_BOTH) x++;
        x += from % per_row * 2;
        map = BG_MAP_CELL(3, 0, from / per_row * 2 + FIRST_ROW);
        map += x;
        switch (CARD_STATS_RACE(card_stats[card])) {
            case TYPE_SPELL:
                tile = CARD_PICTURE_TILE(4);
                break;
            case TYPE_TRAP:
                tile = CARD_PICTURE_TILE(5);
                break;
            default:
                tile = CARD_PICTURE_TILE(CARD_STATS_CATEGORY(card_stats[card]));
                break;
        }
        tile |= CARD_PICTURE_PALETTE << 12;
        if (x > 31) map += NEXT_MAP_HALF;
        map[0] = tile;
        map[32] = tile + CARD_PICTURE_PITCH;
        if (x == 31) map += NEXT_MAP_HALF;
        map[1] = tile + 1;
        map[33] = tile + CARD_PICTURE_PITCH + 1;
    } else {
        s32 width, i;

        if (from < 0 || (u32)(from -= CardListScreen.scroll[list].top) > LAST_LIST_ROW) from = 2;
        if (to < 0 || (u32)(to -= CardListScreen.scroll[other].top) > LAST_LIST_ROW) to = 2;
        if (to >= from) CardListScreen.flight_speed_y = CARD_STEP(to - from);
        else CardListScreen.flight_speed_y = CARD_STEP(from - to) | CARD_FLIGHT_BACK;
        tile = CHOSEN_NAME_TILE;
        map = BG_MAP_CELL(3, 0, from * 2 + FIRST_ROW);
        map += x;
        width = 29;
        if (CardListScreen.view == LIST_VIEW_BOTH) width = 14;
        PUT_NAME_ROW();
        tile = TileBelow(tile, width);
        map += BG_MAP_WIDTH - width;
        PUT_NAME_ROW();
        /* the row is drawn 3 pixels further right and 1 lower than its cells */
        REG_BG1HOFS = 512 - 3;
        REG_BG1VOFS = 256 - 1;
    }
    REG_DISPCNT |= DISPCNT_BG1;
}
