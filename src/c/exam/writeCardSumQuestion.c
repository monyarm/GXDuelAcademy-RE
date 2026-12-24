#include "global.h"
#include "structs/SaveData.h"
#include "game/card.h"
#include "game/text.h"
#include "strings/debug_strings.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void StrCopy(char *dst, const char *src);
void StrCat(char *dst, const char *src);

/* "A" + "B" = ? */
void WriteCardSumQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 i;

    screen->question_text[0] = 0;
    if (IS_JAPANESE_ROM()) {
        StrCopy(screen->question_text, str_open_bracket);
        StrCat(screen->question_text, str_text_color_2);
        for (i = 0; i < screen->question_card_count; i++) {
#ifdef REGION_JP
            if (SAVE_JAPANESE_NAMES)
#else
            if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES)
#endif
                StrCat(screen->question_text,
                       card_names_jp + card_name_offsets_jp[CardIdToNumber(screen->question_cards[i])]);
            else
                StrCat(screen->question_text,
                       card_names + card_name_offsets_lookup[CardIdToNumber(screen->question_cards[i])]);
            StrCat(screen->question_text, str_text_color_7);
            StrCat(screen->question_text, str_close_bracket);
            if (i == screen->question_card_count - 1) {
                StrCat(screen->question_text, str_equals_unknown);
            } else {
                StrCat(screen->question_text, str_plus_open_bracket);
                StrCat(screen->question_text, str_text_color_2);
            }
        }
    } else {
        StrCopy(screen->question_text, str_quote);
        StrCat(screen->question_text, str_text_color_2);
        for (i = 0; i < screen->question_card_count; i++) {
            StrCat(screen->question_text,
                   card_names + card_name_offsets_lookup[CardIdToNumber(screen->question_cards[i])]);
            StrCat(screen->question_text, str_text_color_7);
            StrCat(screen->question_text, str_quote);
            if (i == screen->question_card_count - 1) {
                StrCat(screen->question_text, str_equals_unknown_ascii);
            } else {
                StrCat(screen->question_text, str_plus_quote);
                StrCat(screen->question_text, str_text_color_2);
            }
        }
    }
}
