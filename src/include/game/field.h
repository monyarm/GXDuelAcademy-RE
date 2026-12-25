#ifndef GAME_FIELD_H
#define GAME_FIELD_H

#include "game/bg.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/FieldGridCell.h"

/* the slot in Duelist.cards of the card at a field place, 0xFF without one */
u8 GetCardAtPlace(u16 place);
/* the cursor's place for a field place: row 0 (own hand) to 5 (opponent's hand) in the high byte, column in the low one */
u16 PlaceToCursor(u16 place);
/* piles: the Fusion Deck, the Deck, the Graveyard, the cards removed from play and the hand */
u32 CountPileCards(s32 player, s32 zone);
u32 GetPileCard(s32 player, s32 zone, s32 index);
/* the frame a card at a location is drawn with: its monster category, or a CARD_FRAME_ value */
u16 GetCardFrame(s32 location);
/* draws a cell of the duel field in the current layout; state: bit 0 face up, 1 in Defense Position, 2-3 how high the
   pile is, 4-6 the card's frame, 7 there is a card */
void DrawFieldCell(s32 column, s32 row, u32 state);

static inline void DrawZone(u32 player, u32 zone, u16 shown, u16 frame, u16 height, u16 defense,
                            s32 face_up) {
    DrawFieldCell(field_zone_cells[player][zone].col, field_zone_cells[player][zone].row,
                  (shown & 1) << 7 | (frame & 7) << 4 | (height & 3) << 2 | (defense & 1) << 1 |
                      (face_up & 1));
}

void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* where card n of a player's hand is drawn: the player's own from the left, the opponent's from the right;
   `step` apart, or squeezed into `width` when there are more than 5 */
#define DEFINE_HAND_POSITION(name, x0, y0, step0, width0, x1, y1, step1, width1) \
    u32 name(s32 player, s32 n) {                                                \
        u16 x, y;                                                                \
        s32 count = Duelist[player].hand_count;                                  \
        s32 column = n;                                                          \
        u8 step;                                                                 \
                                                                                 \
        if (count > 10) count = 10;                                              \
        if (column > 9) column = 9;                                              \
        switch (player) {                                                        \
            case 0:                                                              \
                y = y0;                                                          \
                step = step0;                                                    \
                if (count > 5) step = width0 / (count - 1);                      \
                x = column * step + x0;                                          \
                break;                                                           \
            case 1:                                                              \
                x = x1;                                                          \
                y = y1;                                                          \
                step = step1;                                                    \
                if (count > 5) step = width1 / (count - 1);                      \
                x = x - column * step;                                           \
                break;                                                           \
        }                                                                        \
        return POSITION(x, y);                                                   \
    }

extern const u16 *const duel_field_maps[]; /* by layout, 30 cells wide */

/* draws the duel field's map (20 rows, 24 in layout 2), whose tiles start at 1; an empty cell keeps what is
   there (a macro over the function's own variables: as an inline function only one user matches) */
#define DRAW_FIELD_MAP(dst, src, row, column, rows)                          \
    dst = (u16 *)BG_MAP(2);                                                  \
    src = duel_field_maps[DuelFieldState.layout];                            \
    for (row = 0; row < (rows); row++) {                                     \
        for (column = 0; column < 30; column++) {                            \
            if (((const struct MapCell *)src)->tile) dst[column] = *src + 1; \
            src++;                                                           \
        }                                                                    \
        dst += 32;                                                           \
    }

extern const void *const *const duel_field_designs[]; /* by mat and layout */

/* the background of a layout: the sheet of its zones, and `size` bytes of tiles of the mat */
#define LOAD_FIELD_MAT(zones, size)              \
    FastClearMemory(BG_MAP(1), 0x1000);          \
    LOAD_TILES(BG_TILE_ADDRESS(1, 0xD0), zones); \
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2), \
                          duel_field_designs[DuelFieldState.mat][DuelFieldState.layout], size)

#endif
