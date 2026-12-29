#include "global.h"
#include "game/exam_question.h"
#include "structs/SysState.h"

/* ^NNN stands for the text of question NNN */
void WriteExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    const u16 *question = GET_EXAM_QUESTION(screen->question_id);
    const char *text = question[EXAM_QUESTION_TEXT_OFFSET] + (const char *)question;
    char *dst = screen->question_text;

    if (text[0] == '^') {
        s32 number = (text[1] - '0') * 100 + (text[2] - '0') * 10 + (text[3] - '0');
        u32 other = exam_offset_table[number];
        const u8 *place = ((const u16 *)(other + exam_data))[EXAM_QUESTION_TEXT_OFFSET] + exam_data;

        text = (const char *)(other + (u32)place);
    }
    ReplaceCardnameInTemplate(question, text, dst, 1);
}
