#ifndef AI_STATE_H
#define AI_STATE_H

#include "game/steps.h"

/* where the AI is in its turn (ai_phase_steps) */
struct AiState
{
    u8 phase;
    u8 step; /* of the phase; the fields after it start at 0 in each step */
    u8 unk_2;
    u8 unk_3;
    u8 unk_4;
    u8 unk_5;
    u8 unk_6;
    u8 unused_7[3];
    u8 unk_A;
    u8 unused_B;
};
extern struct AiState AiState;

#endif
