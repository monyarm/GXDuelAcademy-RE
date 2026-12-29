#ifndef DUEL_QUOTE_RECORD_H
#define DUEL_QUOTE_RECORD_H

#include "characters.h"

/* What a duelist says in a duel (characters.json "duel_quotes"), by enum DuelQuote and enum Character */
struct DuelQuoteRecord
{
    u16 has_cut_in;
    enum Expression expression:8;
    const char *text;
};
ASSERT_SIZE(DuelQuoteRecord, 8);

extern const struct DuelQuoteRecord char_duel_quote_table[][CHARACTER_COUNT];
extern const u16 char_duel_portraits[CHARACTER_COUNT];

/* the opponent says it, unless they have since the last ClearShownQuote; the names stand for the cards in it */
void SayDuelQuote(enum Character character, enum DuelQuote quote, const char *card, const char *other);
void ClearShownQuote(enum DuelQuote quote);

#endif
