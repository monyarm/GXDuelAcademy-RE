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
    u16 types; /* attribute and race: TOKEN_ATTRIBUTE, TOKEN_RACE */
    u16 level;
    u16 atk;
    u16 def;
};
ASSERT_SIZE(TokenRecord, 0x10);

#define TOKEN_ATTRIBUTE(record) LOW_BYTE((record).types)
#define TOKEN_RACE(record)      ((record).types >> 8)

extern const struct TokenRecord token_records[];
extern const struct TokenRecord token_records_jp[];

#endif
