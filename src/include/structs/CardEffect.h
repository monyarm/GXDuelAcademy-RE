#ifndef CARD_EFFECT_H
#define CARD_EFFECT_H

/* One card_effect_table record (ROM, sorted by card; tools/gxda/card_tables.py "effect",
   card.json `effect`); hooks are NULL or -1 where the card has none */
struct CardEffect
{
    u16 card;
    u8 unused_2[2];
    void *handler;
    u32 flags;
    void *can_target;
    void *condition;
    void *cost;
    void *select_target;
};
ASSERT_SIZE(CardEffect, 0x1C);

extern const struct CardEffect card_effect_table[];

#endif
