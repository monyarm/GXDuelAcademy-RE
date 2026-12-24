#ifndef GAME_CARD_TEXT_H
#define GAME_CARD_TEXT_H

/* the text of a card in a window over the duel (ShowCardText): its lines are rows of sprite tiles used as a ring,
   DuelFieldState.text_row being the first */
#define CARD_TEXT_TILE      800
#define CARD_TEXT_ROWS      14
#define CARD_TEXT_ROW_TILES 16
#define CARD_TEXT_ROW(row)  (OBJ_TILE_ADDRESS(CARD_TEXT_TILE) + (row) * (CARD_TEXT_ROW_TILES * 32))

/* draws a line of the canvas into a row */
void BlitTilesToVram(void *tiles, u16 first, u8 height);
#define DRAW_CARD_TEXT_LINE(row, line) BlitTilesToVram(CARD_TEXT_ROW(row), (line) * CARD_TEXT_ROW_TILES, 1)

#endif
