#ifndef PROMPT_STATE_H
#define PROMPT_STATE_H

/* what is asked, and how it is answered */
enum PromptKind
{
    PROMPT_MESSAGE = 0,
    PROMPT_YES_NO = 1,
    PROMPT_TWO_CHOICES = 2,
    PROMPT_THREE_CHOICES = 3,
    PROMPT_CARD_POSITION = 4,
    PROMPT_TYPE = 5,
    PROMPT_ATTRIBUTE = 6,
    PROMPT_UNUSED = 7, /* F_08079EA4, which nothing calls */
} __attribute__((packed));

struct PromptState
{
    u8 open:1;
    u8 unk_0_1:7;
    u8 lines[4][0x200]; /* four text lines (CreateQuestion) */
    enum PromptKind kind;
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
    u8 refused_answer; /* the Type or Attribute that cannot be chosen, from 1 on */
    u8 unk_813[1];
    u16 cursor; /* the answer it is on */
    u16 answer; /* 1 yes, 0 no (effects set it themselves for the opponent) */
    u8 step;
    u8 unk_819[3];
};
ASSERT_SIZE(PromptState, 0x81C);

extern struct PromptState PromptState;

#endif
