#include "global.h"
#include "audio_ids.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

void DimExamChoice(u32 choice);
void FreeExamCardName(void);
void MoveChoiceFrame(u32 choice);
void AnimateChoiceFrame(u16 has_cards);
void StartChoiceTextChange(void);
void SwitchExamChoice(void);
void MoveExamPageArrows(void);
void CreateExamCardName(void);
void ScrollExamPicture(void);
void ScrollExamPictureAround(void);
s32 ScrollExamCardName(void);
void PlaySfx(enum Sound sound);

/* 1 once A is pressed or the time is over */
s32 AnswerExamQuestion(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 done = 0;

    screen->time_left--;
    if (!screen->choice_moving && SysState.keys_pressed & KEY_A) {
        if (screen->time_left < 0) screen->time_left = 0;
        done = 1;
    }
    if (screen->time_left < 0) {
        done = 1;
    } else if (screen->choice_kind == EXAM_CHOICE_CARDS) {
        if (SysState.keys_pressed & KEY_LEFT && screen->choice) {
            DimExamChoice(screen->choice);
            FreeExamCardName();
            screen->choice--;
            MoveChoiceFrame(screen->choice);
            PlaySfx(SOUND_CURSOR);
        }
        if (SysState.keys_pressed & KEY_RIGHT && screen->choice < screen->choice_count - 1) {
            DimExamChoice(screen->choice);
            FreeExamCardName();
            screen->choice++;
            MoveChoiceFrame(screen->choice);
            PlaySfx(SOUND_CURSOR);
        }
        AnimateChoiceFrame(1);
    } else if (screen->choice_kind == EXAM_CHOICE_TEXTS) {
        if (!screen->choice_moving) {
            if (SysState.keys_pressed & KEY_LEFT && screen->choice) {
                screen->choice--;
                StartChoiceTextChange();
                PlaySfx(SOUND_EXAM_PAGE);
            }
            if (SysState.keys_pressed & KEY_RIGHT && screen->choice < screen->choice_count - 1) {
                screen->choice++;
                StartChoiceTextChange();
                PlaySfx(SOUND_EXAM_PAGE);
            }
        } else {
            SwitchExamChoice();
        }
        MoveExamPageArrows();
    } else if (screen->choice_kind == EXAM_CHOICE_NUMBERS) {
        if (SysState.keys_pressed & KEY_LEFT && screen->choice) {
            screen->choice--;
            MoveChoiceFrame(screen->choice);
            PlaySfx(SOUND_CURSOR);
        }
        if (SysState.keys_pressed & KEY_RIGHT && screen->choice < screen->choice_count - 1) {
            screen->choice++;
            MoveChoiceFrame(screen->choice);
            PlaySfx(SOUND_CURSOR);
        }
        AnimateChoiceFrame(0);
        screen->show_card_name = 0;
    }
    if (screen->show_card_name) {
        CreateExamCardName();
        screen->show_card_name = 0;
    }
    if (screen->cards_scroll) ScrollExamPicture();
    else ScrollExamPictureAround();
    if (ScrollExamCardName() == 1) screen->show_card_name = 1;
    return done;
}
