#ifndef SCRIPTED_DUEL_H
#define SCRIPTED_DUEL_H

/* the commands of a script that are no enum Action; what else it names is queued as an action with its three parameters */
enum ScriptCommand
{
    SCRIPT_END = 0,
    SCRIPT_SHOW_CARD_DETAILS = 516, /* parameter: the card's location */
    SCRIPT_ACTIVATE_CARD = 517,     /* parameters: its location, its target as a word */
    SCRIPT_DISCARD = 521,           /* parameters: the player, how many cards */
    SCRIPT_NORMAL_SUMMON = 522,     /* parameters: the card's location, up to two tributes, face-up */
    SCRIPT_SET_TURN_PLAYER = 532,
};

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
