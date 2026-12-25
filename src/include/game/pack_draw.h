#ifndef GAME_PACK_DRAW_H
#define GAME_PACK_DRAW_H

/* the cards drawn from a booster pack: halfwords with the rarity above the card's number */

#define DRAWN_CARD(card, rarity) ((rarity) << 13 | (card) & 0x1FFF)
#define DRAWN_NUMBER(drawn)      ((drawn) & 0x1FFF)
#define DRAWN_RARITY(drawn)      (((drawn) & 0xE000) >> 13)

s32 Random(void);
u16 IsCardDrawn(u16 card, u16 *cards, u16 count);

/* as many swaps of two of them as there are cards */
#define SHUFFLE_DRAWN_CARDS(cards, size, i) \
    for (i = 0; i < size; i++) {            \
        u16 a = Random() % size;            \
        u16 b = Random() % size;            \
        u16 swapped = cards[a];             \
                                            \
        if (a == b) b = (b + 1) % size;     \
        cards[a] = cards[b];                \
        cards[b] = swapped;                 \
    }

#endif
