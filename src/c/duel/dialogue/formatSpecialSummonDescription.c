#include "global.h"
#include "structs/TokenRecord.h"
#include "strings/system_string.h"

extern const struct TokenRecord token_records_lookup[];
extern const u32 card_name_offsets_lookup[];
extern const char card_names[];
extern const char *const attribute_names[];
extern const char *const type_names[];
u16 CardIdToNumber(u16 card_id);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);

s32 FormatSpecialSummonDescription(u16 token, char *out) {
    char text[256];
    const struct TokenRecord *record;
    u32 is_token;

    if (token == 0) {
        is_token = 0;
    } else {
        const struct TokenRecord *records = token_records_lookup;
        s32 i = token;

        i--;
        record = records + i;
        ReplaceStringInTemplate2(text, str_will_special_summon_due_to_the_effect_of,
                                 card_names + card_name_offsets_lookup[CardIdToNumber(record->ordinal)]);
        ReplaceStringInTemplate2(out, text, attribute_names[TOKEN_ATTRIBUTE(*record)]);
        ReplaceStringInTemplate2(text, out, type_names[TOKEN_RACE(*record)]);
        ReplaceNumberInTemplate(out, text, record->level);
        ReplaceNumberInTemplate(text, out, record->atk);
        ReplaceNumberInTemplate(out, text, record->def);
        is_token = 1;
    }
    return is_token;
}
