#ifndef PROMPT_STATE_H
#define PROMPT_STATE_H

struct PromptState
{
    u8 unk_0_0:1;
    u8 unk_0_1:7;
    u8 lines[4][0x200]; /* four text lines (CreateQuestion) */
    u8 unk_801;
    u8 unk_802;
    u8 unk_803[2];
    u8 unk_805;
    u8 unk_806[2];
    u16 unk_808;
    u16 unk_80A;
    u16 unk_80C;
    u8 unk_80E[2];
    u16 card:15; /* whose position is asked for (CreateCardPositionDialogue) */
    u8 unk_811_7:1;
    u8 unk_812;
    u8 unk_813[1];
    u16 unk_814;
    u16 answer; /* 1 yes, 0 no (effects set it themselves for the opponent) */
    u8 unk_818;
    u8 unk_819[3];
};
ASSERT_SIZE(PromptState, 0x81C);

extern struct PromptState PromptState;

#endif
