#ifndef CARD_TRADE_H
#define CARD_TRADE_H

/* the card trade over the link cable; fields unk_<offset>[_<bit>] until named */
struct CardTrade
{
    u8 step; /* RunCardTrade */
    u8 substep;
    u8 unk_2[6];
    u8 unk_8_0:3;
    u8 unk_8_3:1;
    u8 unk_8_4:4;
    u8 unk_9[3];
};

extern struct CardTrade CardTrade;

#endif
