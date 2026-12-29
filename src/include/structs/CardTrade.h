#ifndef CARD_TRADE_H
#define CARD_TRADE_H

#include "structs/PdaScreen.h"

#include "structs/ObjAnime.h"

/* the card trade over the link cable */
struct CardTrade
{
    u8 step;
    u8 substep;
    u16 card; /* the one to give; 0 before it is chosen */
    u16 received_card;
    u16 frames;  /* waited for the other player */
    u8 choice:1; /* 0 choose the card, 1 trade it */
    u8 failed:1; /* the other player is gone */
    u8 signal_shown:1;
    u8 too_many:1;                        /* copies of the received card in the trunk */
    PdaSlide16 slide:8;                   /* where the cards are, in pixels */
    u16 scroll:8 __attribute__((packed)); /* the text that runs from right to left, in pixels */
    u8 text_scrolls:1;
    u16 text_width:8;                          /* in tiles */
    u16 next_column:8 __attribute__((packed)); /* of the text, to come in next */
    u8 unused_C_5:3;
    u8 unused_D[3];
    struct ObjAnime cursor;
    struct ObjAnime signal; /* a line with waves while the cards are sent */
};

extern struct CardTrade CardTrade;

#endif
