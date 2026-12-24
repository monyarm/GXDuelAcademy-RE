#ifndef BANISH_COST_H
#define BANISH_COST_H

/* what a monster that is summoned by removing monsters from the Graveyard wants (card.json `ai`: param_a holds the
   Attributes, param_b their number) */
struct BanishCost
{
    u16 card;
    u8 attributes[2]; /* enum Attribute */
    u8 count;
    u8 unk_5[3];
};
ASSERT_SIZE(BanishCost, 0x8);

extern struct BanishCost banish_costs[];

#endif
