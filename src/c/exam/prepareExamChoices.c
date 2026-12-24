#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

extern const u32 exam_offset_table[];
extern const u8 exam_data[];

/* the right answer is the first of the four */
#define ANSWER_TEXT(question, order) \
    ((const u8 *)(question) + ((order) == 0 ? (question)[10] : (question)[10 + (order)]))

void LoadExamChoiceCards(void);
const char *GetCardNameOrYesNoString(u32 id);
void CreateExamCardName(void);
void ReplaceCardnameInTemplate(const void *question, const u8 *text, void *dst, u32);
void LoadExamChoices(void);
void Draw26x4Picture(u32);
void CreateNumberChoices(void);

s32 PrepareExamChoices(void) {
    s32 done = 0;
    struct ExamScreen *screen = SysState.exam_screen;
    const u16 *question = (const u16 *)(exam_offset_table[screen->question_id] + exam_data);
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
