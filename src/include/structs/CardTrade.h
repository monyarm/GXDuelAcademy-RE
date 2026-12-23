#ifndef CARD_TRADE_H
#define CARD_TRADE_H

/* the card trade over the link cable */
struct CardTrade
{
    u8 step;
    u8 substep;
    u16 card; /* the one to give; 0 before it is chosen */
    u8 unk_4[4];
    u8 choice:1; /* 0 choose the card, 1 trade it */
    u8 unk_8_1:2;
    u8 unk_8_3:1;
    u16 unk_8_4:8;
    u16 scroll:8 __attribute__((packed)); /* the text that runs from right to left, in pixels */
    u8 unk_A_4:1;
    u16 text_width:8;                          /* in tiles */
    u16 next_column:8 __attribute__((packed)); /* of the text, to come in next */
    u8 unk_C_5:3;
    u8 unk_D[0x2B];
};

extern struct CardTrade CardTrade;

#endif
