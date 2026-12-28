#ifndef CARD_STAT_TEXT_H
#define CARD_STAT_TEXT_H

/* ATK/DEF shown as text for a card ("?", ...; ROM card_stat_text, card.json `stat_text`) */
struct CardStatText
{
    u16 card;
    char atk[8];
    char def[8];
    u16 unused_12;
};
ASSERT_SIZE(CardStatText, 0x14);

extern const struct CardStatText card_stat_text[];

#endif
