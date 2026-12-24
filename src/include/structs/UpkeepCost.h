#ifndef UPKEEP_COST_H
#define UPKEEP_COST_H

/* table: upkeep_costs (tools/name_literals.py --masks names the masks of code that loads it) */

/* A standby-phase cost (ROM upkeep_costs; card.json `upkeep`) */
struct UpkeepCost
{
    u16 card:14;
    u16 kind:2; /* UPKEEP_KINDS in tools/gxda/card_tables.py */
    u16 amount;
};
ASSERT_SIZE(UpkeepCost, 0x4);

#endif
