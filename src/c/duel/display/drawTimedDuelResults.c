#include "global.h"
#include "structs/Duelist.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

s32 GetTimedDuelSeconds(u32 duel);
void FormatTimeMMSS(u32 seconds, char *out);
s32 StringLength(const char *text);
extern const s32 font_desc_width[2][2];

#define TEXT_WIDTH(letters) ((letters) * font_desc_width[1][TextState.large])
/* where a text of that many letters begins in the middle of the screen */
#define CENTERED(letters) (SCREEN_WIDTH / 2 - TEXT_WIDTH(letters) / 2)
#define DRAW_OUTLINED(x, y, color, text)             \
    DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, text); \
    DrawText(x, y, color, text)
#define DRAW_NUMBER_OUTLINED(x, y, color, number)            \
    DrawSjisNumber(x, y, TEXT_OUTLINE | TEXT_WHITE, number); \
    DrawSjisNumber(x, y, color, number)

/* a won timed duel scores 60 to 100 by the time left, 10 less for each retry; returns the height of the results */
s32 DrawTimedDuelResults(void) {
    char time[8];
    s32 y = 12;
    s32 x;
    s32 score;
    s32 limit = GetTimedDuelSeconds(SysState.duel);
    s32 left = Duelist[0].timer;
    s32 passed = limit - left;

    InitResultTextCanvas(1);
    switch (DUEL_FIELD->select.duel_result) {
        case DUEL_TIMED_WON:
            x = CENTERED(StringLength(str_correct));
            DRAW_OUTLINED(x, 24, TEXT_BLUE, str_correct);
            score = left * 120;
            score /= limit;
            if (score > 100) score = 100;
            if (score < 60) score = 60;

            x = CENTERED(StringLength(str_time_passed) + 6);
            y = 48;
            DRAW_OUTLINED(x, y, TEXT_DARK_GRAY, str_time_passed);
            FormatTimeMMSS(passed, time);
            x += TEXT_WIDTH(StringLength(str_time_passed) + 1);
            DRAW_OUTLINED(x, y, TEXT_DARK_GRAY, time);

            if (DUEL_FIELD->select.puzzle_retries != 0) {
                x = CENTERED(StringLength(str_number_of_retries) + 4);
                y = 64;
                DRAW_OUTLINED(x, y, TEXT_DARK_GRAY, str_number_of_retries);
                x += TEXT_WIDTH(StringLength(str_number_of_retries) + 1);
                DRAW_NUMBER_OUTLINED(x, y, TEXT_BLUE, DUEL_FIELD->select.puzzle_retries);
                score -= DUEL_FIELD->select.puzzle_retries * 10;
                if (score < 0) score = 0;
            }
            break;
        case DUEL_TIMED_LOST:
            x = CENTERED(StringLength(str_incorrect));
            y = 36;
            DRAW_OUTLINED(x, y, TEXT_RED, str_incorrect);
            score = 0;
            break;
    }
    y += 14;
    CopyResultCanvasToBg();

    InitResultLinesCanvas();
    DrawText(2, 9, TEXT_OUTLINE | TEXT_BLUE, str_timed_duel_score);
    DrawText(2, 9, TEXT_WHITE, str_timed_duel_score);
    DRAW_NUMBER_OUTLINED(192, 21, TEXT_BLUE, score);
    CopyResultTextToBg();
    SysState.timed_duel_score = score;
    return y;
}
