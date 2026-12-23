#ifndef CARD_POSITION_H
#define CARD_POSITION_H

/* where a card is drawn on the duel screen */
struct CardPosition
{
    u32 player:1;
    u32 zone:7; /* enum Zone */
    u32 index:6;
    u32 defense_position:1;
    u32 face_up:1;
    u32 unk_2:16;
};

#endif
