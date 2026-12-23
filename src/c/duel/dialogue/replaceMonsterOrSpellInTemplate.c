#include "global.h"
#include "structs/MapMenu.h"
#include "strings/str_licensed_by_nintendo.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

char *StrCopy(char *dst, const char *src);

/* writes a duel message: #E, #R and #S and #M1 give the card's name, #P the player's, #M2 the second name */
void ReplaceMonsterOrSpellInTemplate(const char *template, const char *card, const char *other) {
    const char *src = template;
    char *dst = (char *)&DuelState + 0x43B;
    s32 replaced;

    while (*src != 0) {
        replaced = 0;
        if (*src == '#') {
            switch (src[1]) {
                case 'P':
                    dst = StrCopy(dst, str_fmt_color_6);
                    dst = StrCopy(dst, SaveData.player_name);
                    dst = StrCopy(dst, str_fmt_color_7);
                    src += 2;
                    continue;
                case 'M':
                    switch (src[2]) {
                        case '1':
                            if (card == NULL) break;
                            dst = StrCopy(dst, str_fmt_color_5);
                            dst = StrCopy(dst, card);
                            dst = StrCopy(dst, str_fmt_color_7);
                            src += 3;
                            continue;
                        case '2':
                            if (other == NULL) break;
                            dst = StrCopy(dst, str_fmt_color_2);
                            dst = StrCopy(dst, other);
                            dst = StrCopy(dst, str_fmt_color_7);
                            src += 3;
                            continue;
                    }
                    break;
                case 'E':
                case 'R':
                case 'S':
                    dst = StrCopy(dst, str_fmt_color_5);
                    dst = StrCopy(dst, card);
                    dst = StrCopy(dst, str_fmt_color_7);
                    src += 2;
                    replaced = 1;
                    break;
            }
        }
        if (!replaced) *dst++ = *src++;
    }
    *dst = 0;
}
