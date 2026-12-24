#ifndef DECK_STATS_H
#define DECK_STATS_H

/* what a deck is made of; the opponent of a duel against a random deck is fitted to the player's */
struct DeckStats
{
    s32 low_monsters;    /* Levels 1 to 4 */
    s32 strong_monsters; /* those of them with more than 1500 ATK */
    s32 one_tribute_monsters;
    s32 two_tribute_monsters;
    s32 spells;
    s32 traps;
    s32 low_max_atk; /* of the Levels 1 to 4 */
    s32 low_max_def;
    s32 max_atk;
    s32 max_def;
    s32 average_atk;
    s32 average_def;
};
ASSERT_SIZE(DeckStats, 0x30);

#endif
