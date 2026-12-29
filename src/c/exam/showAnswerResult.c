#include "global.h"
#include "audio_ids.h"
#include "structs/ExamScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void CreateExamPicture(u32 which);
void ShowExamPicture(void);
void HideExamPicture(void);
void FreeExamPicture(void);
s32 GetExamScore(void);
void DrawExamPoints(s32 points);
void ScrollExamPicture(void);
void ScrollExamPictureAround(void);
void AnimateChoiceFrame(u16 has_cards);
void MoveExamPageArrows(void);
void SwitchExamChoice(void);
void CreateExamCardName(void);
s32 ScrollExamCardName(void);
void PlaySfx(enum Sound sound);

s32 ShowAnswerResult(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;
    u16 result;

    if (screen->time_left < 0) result = ANSWER_TOO_LATE;
    else result = screen->choice != screen->right_choice;
    switch (screen->sub_step) {
        case 0:
            CreateExamPicture(result);
            screen->sub_step++;
            break;
        case 1:
            screen->timer = 90;
            ShowExamPicture();
            if (result == ANSWER_RIGHT) {
                screen->expression = 2;
                PlaySfx(SOUND_SUCCESS);
            } else {
                screen->expression = 4;
                PlaySfx(SOUND_FAILURE);
            }
            screen->sub_step++;
            break;
        case 2:
            if (--screen->timer == 0) screen->sub_step++;
            break;
        case 3:
            HideExamPicture();
            screen->sub_step++;
            break;
        case 4:
            FreeExamPicture();
            screen->sub_step++;
            break;
        case 5: {
            u32 right = LOW_BYTE(screen->answers), wrong = HIGH_BYTE(screen->answers);

            if (result == ANSWER_RIGHT) {
                u32 question = screen->questions[LOW_BYTE(screen->progress)];

                right++;
                screen->time_score += screen->time_left > 1 ? screen->time_left : 1;
                SaveData.exam_questions[question].right = 1;
            } else {
                wrong++;
            }
            screen->answers = HALFWORD(right, wrong);
            DrawExamPoints(GetExamScore());
            screen->sub_step++;
            break;
        }
        default:
            done = 1;
            break;
    }
    if (screen->cards_scroll) ScrollExamPicture();
    else ScrollExamPictureAround();
    if (screen->choice_kind == EXAM_CHOICE_CARDS || screen->choice_kind == EXAM_CHOICE_NUMBERS) {
        AnimateChoiceFrame(0);
    } else if (screen->choice_kind == EXAM_CHOICE_TEXTS) {
        MoveExamPageArrows();
        if (screen->choice_moving) SwitchExamChoice();
    }
    if (screen->show_card_name) {
        CreateExamCardName();
        screen->show_card_name = 0;
    }
    if (ScrollExamCardName() == 1) screen->show_card_name = 1;
    return done;
}
