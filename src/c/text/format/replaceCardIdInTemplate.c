#include "global.h"
#include "game/card.h"
#include "game/text.h"
#include "strings/debug_strings.h"

char *StrCat(char *dst, const char *src);
u16 CardIdToNumber(u16 id);

/* copies the text with the first "%c" and four digits, a card's id, as the card's name in quotes */
void ReplaceCardIdInTemplate(char *dst, const char *src) {
    s32 id = 0;

    while (*src != 0) {
        if (*src == '%' && src[1] == 'c') {
            s32 i;

            src += 2;
            for (i = 0; i < 4; i++) {
                id *= 10;
                id += *(u8 *)src++ - '0';
            }
            *dst = 0;
            StrCat(dst, str_opening_quote);
            StrCat(dst, card_names + card_name_offsets_lookup[CardIdToNumber(id)]);
            StrCat(dst, REGION_JP ? str_closing_quote : str_opening_quote);
            StrCat(dst, src);
            return;
        }
        *dst = *src;
        src++;
        dst++;
    }
}
