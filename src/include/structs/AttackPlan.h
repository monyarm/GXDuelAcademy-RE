#ifndef ATTACK_PLAN_H
#define ATTACK_PLAN_H

/* how an attack ends for the two monsters */
enum AttackResult
{
    ATTACK_DESTROYS_NONE = 0,
    ATTACK_DESTROYS_TARGET = 1,
    ATTACK_DESTROYS_ATTACKER = 2,
    ATTACK_DESTROYS_BOTH = 3,
};

/* an attack the AI weighs up (PlanAttack, FindBestAttack) */
struct AttackPlan
{
    u8 attacker; /* locations */
    u8 target;   /* LOCATION_NONE: the player */
    u32 direct:1;
    u32 result:2;                         /* enum AttackResult */
    s32 score:21 __attribute__((packed)); /* damage to the player less damage to the AI */
    u8 unk_5[3];
};

#endif
