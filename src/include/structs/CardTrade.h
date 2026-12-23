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
    u8 unk_8_4:4;
    u8 unk_9[0x2F];
};

extern struct CardTrade CardTrade;

#endif
