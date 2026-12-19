#include "global.h"
#include "structs/TokenRecord.h"

extern u8 token_names[];
extern u8 table_17D759C[];

u8 *F_080DD97C(u16 a0) {
    u8 *r;
    if (a0 == 0) r = table_17D759C;
    else r = &token_names[token_records[a0 - 1].reading];
    return r;
}
