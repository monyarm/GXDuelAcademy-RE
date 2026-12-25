#ifndef TOKEN_RECORD_H
#define TOKEN_RECORD_H

#include "card_types.h"

/* A token card (ROM token_records / token_records_jp, indexed by ordinal - 1; tools/export_tokens.py) */
struct TokenRecord
{
    u16 ordinal;
    u16 name;    /* offset into token_names */
    u16 reading; /* offset of the JP reading (same as name in English) */
    u16 art;
    enum Attribute attribute;
    enum Type race;
    u16 level;
    u16 atk;
    u16 def;
};
ASSERT_SIZE(TokenRecord, 0x10);

/* race, taken out of the halfword it shares with attribute, as the text of a token's description reads it */
#define TOKEN_RACE(record) (*(const u16 *)&(record)->attribute >> 8)

extern const struct TokenRecord token_records[];
extern const struct TokenRecord token_records_jp[];

#endif
