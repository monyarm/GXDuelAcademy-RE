#ifndef DUEL_SETTINGS_H
#define DUEL_SETTINGS_H

/* the settings screen before a link duel: coin toss, turn order, match and time limit */
struct DuelSettings
{
    u8 step;
    u8 timer;
    u8 choice:1; /* of the question shown */
    u8 tails:1;  /* how the coin fell */
    u32 chooses_order:1;
    u16 match:1;
    u8 time_limit:2; /* 0 none, 1 10 minutes, 2 30 minutes */
    u8 cancelled:1;
};

extern struct DuelSettings DuelSettings;

#endif
