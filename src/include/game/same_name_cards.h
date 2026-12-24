#ifndef GAME_SAME_NAME_CARDS_H
#define GAME_SAME_NAME_CARDS_H

/* pairs of cards that count as one (card.json same_name_group), by id */
struct SameNameCards
{
    u16 card;
    u16 other;
};
#define SAME_NAME_CARD_PAIRS 26
extern const struct SameNameCards same_name_cards[SAME_NAME_CARD_PAIRS];

#endif
