#include "global.h"
#include "structs/ExamScreen.h"
#include "game/exam_question.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

/* returns 1 when the question is loaded, on the second call */
s32 LoadExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 number = screen->questions[LOW_BYTE(screen->progress)];
    const u16 *question = GET_EXAM_QUESTION(number);
    u32 i, count;
    s32 first, second;
    u16 swapped;
    s32 unused[4]; /* never used, but the original keeps room for it */

    if (!screen->step_started) {
        screen->expression = 1;
        SaveData.exam_questions[number].asked = 1;
        screen->step_started = 1;
        return 0;
    }
    screen->question_id = number;
    screen->question_kind = EXAM_FORMAT_QUESTION_KIND(question[EXAM_QUESTION_FORMAT]);
    screen->choice_kind = EXAM_FORMAT_CHOICE_KIND(question[EXAM_QUESTION_FORMAT]);
    screen->choice_count = EXAM_FORMAT_CHOICE_COUNT(question[EXAM_QUESTION_FORMAT]);
    screen->time_bar_shown = 0;
    switch (screen->question_kind) {
        case EXAM_QUESTION_CARDS:
            for (i = 0; i < 4; i++) {
                s32 card = question[EXAM_QUESTION_SHOWN_CARDS + i];

                if (card == 0) break;
                screen->question_card_count = i + 1;
                screen->question_cards[i] = card;
            }
            break;
    }
    count = EXAM_FORMAT_CHOICE_COUNT(question[EXAM_QUESTION_FORMAT]);
    if (count == 0) count = 1;
    for (i = 0; i < 4; i++) screen->choice_order[i] = i;
    for (i = 0; i < 500; i++) {
        first = Mod(Random(), count);
        second = Mod(Random(), count);
        swapped = screen->choice_order[first];
        screen->choice_order[first] = screen->choice_order[second];
        screen->choice_order[second] = swapped;
    }
    for (i = 0; i < 4; i++) {
        if (screen->choice_order[i] == 0) screen->right_choice = i;
    }
    switch (screen->choice_kind) {
        case EXAM_CHOICE_CARDS:
            for (i = 0; i < screen->choice_count; i++)
                screen->choice_cards[i] =
                    screen->choice_order[i] == 0
                        ? question[EXAM_QUESTION_CARD_CHOICES]
                        : question[EXAM_QUESTION_CARD_CHOICES + screen->choice_order[i]];
            break;
        case EXAM_CHOICE_NUMBERS:
            for (i = 0; i < screen->choice_count; i++) screen->choice_cards[i] = 4000;
            break;
    }
    return 1;
}
