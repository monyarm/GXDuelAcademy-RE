#ifndef EXAM_SCREEN_H
#define EXAM_SCREEN_H

#include "structs/Sprite.h"

enum ExamQuestionKind
{
    EXAM_QUESTION_CARDS = 1,
    EXAM_QUESTION_TEXT = 2,
};
typedef enum ExamQuestionKind ExamQuestionKind8 __attribute__((mode(QI)));

enum ExamChoiceKind
{
    EXAM_CHOICE_TEXTS = 1,
    EXAM_CHOICE_CARDS = 2,
    EXAM_CHOICE_NUMBERS = 3,
};
typedef enum ExamChoiceKind ExamChoiceKind8 __attribute__((mode(QI)));

/* ExamScreen.step, of exam_steps */
enum ExamStep
{
    EXAM_STEP_START = 0,
    EXAM_STEP_LOAD_QUESTION = 5,
    EXAM_STEP_GRADE = 16,
};

enum AnswerResult
{
    ANSWER_RIGHT,
    ANSWER_WRONG,
    ANSWER_TOO_LATE,
};

/* the written exam */
struct ExamScreen
{
    u16 result:2; /* 1 passed, 2 failed */
    u16 score:7;
    u16 unused_0_9:7;
    u8 unused_2[2];
    void (*previous_vblank_callback)(void);
    s16 timer;
    s16 frames;
    u16 progress; /* HALFWORD(the number of the question from 0, how many there are) */
    u16 pass_score;
    ExamQuestionKind8 question_kind:4;
    ExamChoiceKind8 choice_kind:4;
    u8 scoring; /* GetExamScore: 0 by right answers, 1 by the time left at them */
    s16 time_left;
    s16 time_limit;
    u16 answers; /* HALFWORD(right, wrong) */
    u32 time_score;
    u16 examiner;
    u16 question_id;
    u16 right_choice;
    u16 choice; /* 0 .. choice_count - 1 */
    u16 questions[20];
    u16 question_size; /* in tiles: the height, or the width of one that scrolls by in a line */
    u16 text_column;   /* of the question, the next one to draw */
    u16 next_column;
    s16 scroll_x;
    u16 scroll_y;
    u16 picture_scroll;
    char question_text[0x200];
    u16 question_card_count;
    s16 question_cards[3];
    u16 choice_count;
    u16 choice_order[4]; /* the right one is 0 */
    u8 unused_26A[2];
    const char *choice_texts[4];
    s16 choice_cards[4]; /* when the choices are cards */
    char choice_text_buffers[4][0x80];
    struct Sprite *choice_sprites[4][4];
    u16 frame_x;
    u16 frame_y;
    s16 frame_from_x;
    s16 frame_from_y;
    s16 frame_to_x;
    s16 frame_to_y;
    u16 move_timer;
    u16 move_frames;
    struct Sprite *arrows[4];
    const u8 *card_name;     /* the chosen card's, from the first letter not drawn yet */
    s16 card_name_places[7]; /* of the sprites, in the whole name */
    s16 card_name_x;         /* of the next letter in the next sprite */
    s16 card_name_scroll;
    u16 card_name_width;
    s16 card_name_wait; /* frames until it starts to scroll */
    u8 unused_4FE[2];
    struct Sprite *card_name_sprites[7];
    struct Sprite *picture_sprites[4];
    u16 picture_sprite_count;
    u8 unused_52E[2];
    struct Sprite *points_sprites[3];
    u16 step;
    u16 sub_step;
    u32 layer_buffer;
    u8 owns_vblank:1;
    u8 cards_scroll:1;
    u8 choice_moving:1;
    u8 show_card_name:1;
    u8 card_name_shown:1;
    u8 card_name_scrolls:1; /* too long for the screen */
    u8 step_started:1;
    u8 time_bar_shown:1;
    u8 expression:4;
    u8 unused_545_4:4;
    u8 unused_546[2];
};
ASSERT_SIZE(ExamScreen, 0x548);

extern struct ExamScreen ExamScreen;

/* where the pictures of the cards to choose from lie, in 32-byte tiles */
struct ExamChoiceTiles
{
    u16 color[4];
    u16 dimmed[4];
};
extern const struct ExamChoiceTiles exam_choice_tiles;

#endif
