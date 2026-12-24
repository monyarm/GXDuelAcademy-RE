#ifndef BATTLE_FORECAST_H
#define BATTLE_FORECAST_H

/* what the AI's attacks of this turn would do together (SimulateAiAttacks) */
struct BattleForecast
{
    s32 score:23; /* damage to the player less damage to the AI */
    u32 destroyed:3;
    u32 lost:3; /* the AI's own monsters */
    u32 attacker_count:3;
    u8 attackers[8]; /* locations */
};
ASSERT_SIZE(BattleForecast, 0xC);

#endif
