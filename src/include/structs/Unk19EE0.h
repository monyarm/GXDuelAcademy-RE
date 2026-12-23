#ifndef UNK_19EE0_H
#define UNK_19EE0_H

struct Unk19EE0
{
    u16 unk_0_0:1;
    u16 phase_step:8; /* duel_phase_steps */
    u16 unk_0_9:7;
    u8 unk_2[2];
    u32 shown_life_points[2]; /* the numbers drawn, by player */
    s16 life_point_balance;   /* F_0801F3B4 */
};

extern struct Unk19EE0 UnkRam_02019EE0;

#endif
