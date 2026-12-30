#ifndef UPKEEP_COST_H
#define UPKEEP_COST_H

/* table: upkeep_costs (tools/name_literals.py --masks names the masks of code that loads it) */

/* what a card with an upkeep costs (UPKEEP_KINDS in tools/gxda/card_tables.py) */
enum UpkeepKind
{
    UPKEEP_LIFE_POINTS = 0,
    UPKEEP_TRIBUTE = 1,
    UPKEEP_SPELL_COUNTER = 2,
    UPKEEP_KIND_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

/* A standby-phase cost (ROM upkeep_costs; card.json `upkeep`) */
struct UpkeepCost
{
    u16 card:14;
    enum UpkeepKind kind:2;
    u16 amount;
};
ASSERT_SIZE(UpkeepCost, 0x4);

extern const struct UpkeepCost upkeep_costs[];

#endif
