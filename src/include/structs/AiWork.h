#ifndef AI_WORK_H
#define AI_WORK_H

struct AiWork
{
    /* the monsters with the highest ATK in Attack Position and with the highest DEF in Defense Position, by player:
       location | value << 16 */
    u32 best_attacker[2];
    u32 best_defender[2];
    u8 unk_10[22432];
};
ASSERT_SIZE(AiWork, 0x57B0);

extern struct AiWork AiWork;

#endif
