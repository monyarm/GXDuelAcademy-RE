#ifndef CARD_POSITION_H
#define CARD_POSITION_H

/* where a card is drawn on the duel screen */
struct CardPosition
{
    u32 player:1;
    u32 zone:7;
    u32 index:6;
    u8 defense_position:1;
    u8 face_up:1;
    u32 unused_2:16;
};

#endif
