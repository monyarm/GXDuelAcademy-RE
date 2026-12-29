#ifndef DUEL_QUOTE_H
#define DUEL_QUOTE_H

#include "characters.h"

/* What a duelist says in a duel (characters.json "duel_quotes"), by enum QuoteSituation and enum Character */
struct DuelQuote
{
    u16 has_cut_in;
    enum Expression expression:8;
    const char *text;
};
ASSERT_SIZE(DuelQuote, 8);

extern const struct DuelQuote char_duel_quote_table[][CHARACTER_COUNT];
extern const u16 char_duel_portraits[CHARACTER_COUNT];

/* the opponent says it, unless they have since the last ClearShownQuote; the names stand for the cards in it */
void SayDuelQuote(enum Character character, enum QuoteSituation situation, const char *card,
                  const char *other);
void ClearShownQuote(enum QuoteSituation situation);

#endif
