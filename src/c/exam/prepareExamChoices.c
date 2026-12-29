#include "global.h"
#include "game/exam_question.h"
#include "structs/SysState.h"

/* the right answer is the first of the four */
#define ANSWER_TEXT(question, order)                                                   \
    ((const char *)(question) + ((order) == 0 ? (question)[EXAM_QUESTION_CHOICE_TEXTS] \
                                              : (question)[EXAM_QUESTION_CHOICE_TEXTS + (order)]))

void LoadExamChoiceCards(void);
const char *GetCardNameOrYesNoString(u32 id);
void CreateExamCardName(void);
void LoadExamChoices(void);
void Draw26x4Picture(u32);
void CreateNumberChoices(void);

s32 PrepareExamChoices(void) {
    s32 done = 0;
    struct ExamScreen *screen = SysState.exam_screen;
    const u16 *question = GET_EXAM_QUESTION(screen->question_id);
    u32 i;

    if (!screen->step_started) screen->step_started = 1;
    if (screen->choice_kind == EXAM_CHOICE_CARDS) {
        screen->choice = screen->choice_count > 2 ? 1 : 0;
        LoadExamChoiceCards();
        for (i = 0; i < screen->choice_count; i++)
            screen->choice_texts[i] = GetCardNameOrYesNoString(screen->choice_cards[i]);
        screen->show_card_name = 0;
        screen->card_name_shown = 0;
        CreateExamCardName();
        screen->timer = 0;
        screen->sub_step++;
    } else if (screen->choice_kind == EXAM_CHOICE_TEXTS) {
        screen->choice = 0;
        for (i = 0; i < screen->choice_count; i++) {
            ReplaceCardnameInTemplate(question, ANSWER_TEXT(question, screen->choice_order[i]),
                                      screen->choice_text_buffers[i], 0);
            screen->choice_texts[i] = screen->choice_text_buffers[i];
        }
        LoadExamChoices();
        Draw26x4Picture(screen->choice);
        screen->show_card_name = 0;
        screen->card_name_shown = 0;
        screen->choice_moving = 0;
        screen->show_card_name = 0;
    } else if (screen->choice_kind == EXAM_CHOICE_NUMBERS) {
        screen->choice = screen->choice_count > 2 ? 1 : 0;
        for (i = 0; i < screen->choice_count; i++) {
            ReplaceCardnameInTemplate(question, ANSWER_TEXT(question, screen->choice_order[i]),
                                      screen->choice_text_buffers[i], 0);
            screen->choice_texts[i] = screen->choice_text_buffers[i];
        }
        CreateNumberChoices();
        screen->show_card_name = 0;
        screen->card_name_shown = 0;
        screen->timer = 0;
        screen->sub_step++;
    }
    done = 1;
    return done;
}
