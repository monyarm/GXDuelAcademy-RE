#include "global.h"
#include "structs/TokenRecord.h"

extern u8 token_names_lookup[];
extern u8 table_17D759C[];
extern struct TokenRecord token_records_lookup[];

u8 *GetTokenNameKana(u16 token) {
    u8 *r;
    if (token == 0) r = table_17D759C;
    else r = &token_names_lookup[token_records_lookup[token - 1].reading];
    return r;
}
