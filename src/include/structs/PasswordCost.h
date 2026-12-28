#ifndef PASSWORD_COST_H
#define PASSWORD_COST_H

/* what the password machine charges for a card; one without a record costs 1000 */
struct PasswordCost
{
    u8 blocked:1; /* the machine does not sell it */
    u8 unused_0_1:7;
    u8 unused_1;
    u16 id;
    u32 cost; /* in DP */
};
ASSERT_SIZE(PasswordCost, 8);

extern const struct PasswordCost password_costs[]; /* by id */

#endif
