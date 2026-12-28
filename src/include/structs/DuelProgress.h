#ifndef DUEL_PROGRESS_H
#define DUEL_PROGRESS_H

/* the steps of a duel: indices of duel_phase_steps */
enum DuelStep
{
    DUEL_STEP_START = 0,
    DUEL_STEP_OPENING = 1,
    DUEL_STEP_BEGIN_TURN = 2,
    DUEL_STEP_DRAW_PHASE = 3,
    DUEL_STEP_STANDBY_PHASE = 4,
    DUEL_STEP_MAIN_AND_BATTLE_PHASES = 5,
    DUEL_STEP_END_PHASE = 6,
    DUEL_STEP_FINISH_TURN = 7,
    DUEL_STEP_OPPONENT_TURN = 8,
    DUEL_STEP_FINISH_DUEL = 9,
    DUEL_STEP_START_DEMO = 11,
    DUEL_STEP_RUN_DEMO = 12,
    DUEL_STEP_END_DEMO = 13,
    DUEL_STEP_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

struct DuelProgress
{
    u8 demo:1; /* a demo script plays the duel */
    enum DuelStep phase_step:8;
    u16 unused_0_9:7;
    u8 unused_2[2];
    u32 shown_life_points[2]; /* the numbers drawn, by player */
    s16 life_point_balance;
    u8 unused_E[2];
};

extern struct DuelProgress DuelProgress;

#endif
