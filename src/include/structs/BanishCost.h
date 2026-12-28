#ifndef BANISH_COST_H
#define BANISH_COST_H

#include "card_types.h"

/* what a monster that is summoned by removing monsters from the Graveyard wants (card.json `ai`: param_a holds the
   Attributes, param_b their number) */
struct BanishCost
{
    u16 card;
    enum Attribute attributes[2];
    u8 count;
    u8 unused_5[3];
};
ASSERT_SIZE(BanishCost, 0x8);

extern struct BanishCost banish_costs[];

#endif
