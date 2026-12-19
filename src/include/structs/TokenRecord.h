#ifndef TOKEN_RECORD_H
#define TOKEN_RECORD_H

/* A token card (ROM token_records / token_records_jp, indexed by ordinal - 1; tools/export_tokens.py) */
struct TokenRecord
{
    u16 ordinal;
    u16 name;               /* offset into token_names */
    u16 reading;            /* offset of the JP reading (same as name in English) */
    u16 art;
    u8 attribute;           /* attributes.csv */
    u8 race;                /* races.csv */
    u16 level;
    u16 atk;
    u16 def;
}; /* size 0x10 */

extern const struct TokenRecord token_records[];
extern const struct TokenRecord token_records_jp[];

#endif
