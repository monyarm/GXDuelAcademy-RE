#ifndef CARD_EFFECT_H
#define CARD_EFFECT_H

/* One card_effect_table record (ROM, sorted by card; tools/gxda/card_tables.py "effect",
   card.json `effect`); hooks are NULL or -1 where the card has none (_F_0800F6E0 tests -1) */
struct CardEffect
{
    u32 card;
    void *handler;          /* Effect<X>: resolves the effect */
    u32 flags;
    void *can_target;       /* CanTarget<X> */
    void *condition;        /* Condition<X> */
    void *cost;             /* Cost<X> */
    void *select_target;    /* SelectTarget<X> */
}; /* size 0x1C */

extern const struct CardEffect card_effect_table[];

#endif
