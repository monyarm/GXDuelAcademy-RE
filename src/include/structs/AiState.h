#ifndef AI_STATE_H
#define AI_STATE_H

#include "game/steps.h"

/* the AI's running plan (F_08074A4C, AiRunStep); fields unk_<offset> until named */
struct AiState
{
    u8 plan;
    u8 step; /* of the plan; the fields after it start at 0 in each step */
    u8 unk_2;
    u8 unk_3;
    u8 unk_4;
    u8 unk_5;
    u8 unk_6;
    u8 unk_7[3];
    u8 unk_A;
    u8 unk_B;
};
extern struct AiState AiState;

#endif
