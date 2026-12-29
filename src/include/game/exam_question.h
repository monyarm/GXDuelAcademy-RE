#ifndef GAME_EXAM_QUESTION_H
#define GAME_EXAM_QUESTION_H

#include "structs/ExamScreen.h"

/* A question of the written exam (exam.json) is an array of halfwords, followed by its texts. */
enum ExamQuestionPlace
{
    EXAM_QUESTION_FORMAT,           /* EXAM_FORMAT_* */
    EXAM_QUESTION_SHOWN_CARDS,      /* 4: shown as the question, or named by %1 to %4 in the texts */
    EXAM_QUESTION_CARD_CHOICES = 5, /* 4: the first is right, as with the texts; %5 to %8 */
    EXAM_QUESTION_TEXT_OFFSET = 9,  /* from the question */
    EXAM_QUESTION_CHOICE_TEXTS,     /* 4 offsets */
};

static inline u16 Nibble(u16 word, u32 shift) {
    return word >> shift & 15;
}
#define EXAM_FORMAT_CHOICE_COUNT(format)  Nibble(format, 4)
#define EXAM_FORMAT_CHOICE_KIND(format)   Nibble(format, 8)
#define EXAM_FORMAT_QUESTION_KIND(format) Nibble(format, 12)

extern const u32 exam_offset_table[];
extern const u8 exam_data[];

#define GET_EXAM_QUESTION(number) ((const u16 *)(exam_offset_table[number] + exam_data))

s32 ReplaceCardnameInTemplate(const u16 *question, const char *text, char *out, u16 colored);

#endif
