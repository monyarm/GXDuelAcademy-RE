#ifndef GAME_FIELD_H
#define GAME_FIELD_H

#include "game/duel.h"

/* a place on the duel field: enum Zone in the low bits, the player in bit 7, the slot or the place in the pile above */
#define FIELD_PLACE(player, zone, index) ((index) << 8 | (player) << 7 | (zone))

/* the slot in Duelist.cards of the card at a field place, 0xFF without one */
u8 GetCardAtPlace(u16 place);
/* the cursor's place for a field place: row 0 (own hand) to 5 (opponent's hand) in the high byte, column in the low one */
u16 PlaceToCursor(u16 place);
/* piles: the Fusion Deck, the Deck, the Graveyard, the cards removed from play and the hand */
u32 CountPileCards(s32 player, s32 zone);
u32 GetPileCard(s32 player, s32 zone, s32 index);
/* the frame a card at a location is drawn with: its monster category, or a CARD_FRAME_ value */
u16 GetCardFrame(s32 location);

enum CardFrame
{
    CARD_FRAME_SPELL = 4,
    CARD_FRAME_TRAP = 5,
    CARD_FRAME_TOKEN = 7,
};

#endif
