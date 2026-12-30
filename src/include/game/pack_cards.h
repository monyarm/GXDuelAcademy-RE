#ifndef GAME_PACK_CARDS_H
#define GAME_PACK_CARDS_H

#include "global.h"

extern const s16 sine_table[];

/* the row of the cards that came out of a pack: from one card to the next, and the wave they lie on */
#define CARD_WIDTH    43
#define FIRST_CARD_X  14
#define WAVE_Y(angle) ((112 * 256 - sine_table[angle] * 48 >> 8) - 56)

void DrawFloatingPackCards(u16 count, u16 time, u16 duration);

#endif
