#ifndef SCRIPTED_DUEL_H
#define SCRIPTED_DUEL_H

/* a duel that plays by itself: a tutorial (PlayDemoDuel) */
struct ScriptedDuel
{
    const u16 *script; /* the next command, four words each; NULL for none */
    u16 deck;          /* of deck_char_table */
    u8 step;
    u8 frames;            /* since the script's end */
    u8 animation_speed:2; /* the player's options (RestoreAnimationOptions) */
    u8 simple_battle:1;
    u8 unused_8_3:5;
    u8 unused_9[3];
};
ASSERT_SIZE(ScriptedDuel, 0xC);

extern struct ScriptedDuel ScriptedDuel;

#endif
