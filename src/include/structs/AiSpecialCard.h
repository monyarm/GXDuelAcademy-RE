#ifndef AI_SPECIAL_CARD_H
#define AI_SPECIAL_CARD_H

/* A card with AI parameters (ROM ai_special_bank; card.json `ai` {param_a, param_b}); the code
   reads param_a as two bytes */
struct AiSpecialCard
{
    u16 card;
    u8 param_a_lo;
    u8 param_a_hi;
    u16 param_b;
    u16 unk_6;
};
ASSERT_SIZE(AiSpecialCard, 0x8);

extern const struct AiSpecialCard ai_special_bank[];

#endif
