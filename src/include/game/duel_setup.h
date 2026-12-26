#ifndef GAME_DUEL_SETUP_H
#define GAME_DUEL_SETUP_H

/* the questions before a duel (enum SetupPrompt): a bar with the question and the answers in boxes that slide in from
   both sides. DuelSettings.step 0 asks, 1 blinks the answer, the last ones slide everything out. */
#include "structs/DuelFieldState.h"
#include "structs/DuelSettings.h"
#include "structs/SaveData.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"

/* the palettes of the two sides; in a link duel the first is the parent's */
#define FIRST_COLOR  4
#define SECOND_COLOR 6

#define SETUP_BOX    (&DuelFieldState.objects[0])
#define SETUP_CURSOR (&DuelFieldState.objects[1])

/* the first tiles of the texts */
#define QUESTION_TILE     0x1C0
#define LEFT_ANSWER_TILE  0x290
#define RIGHT_ANSWER_TILE 0x2D0
#define THIRD_ANSWER_TILE 0x310
#define YES_TILE          0x350
#define NO_TILE           0x390

void DrawQuestionTitleBar(s32 up);
void DrawChoiceFromLeft(s32 out, s32 y, u16 tile);
void DrawChoiceFromRight(s32 out, s32 y, u16 tile);
void DrawYesNoBox(s32 y);
void LoadSetupTexts(const char *question, const char *left, const char *right);

/* how far the bar and the answers are out of the screen */
#define SLIDE_OUT_AFTER(last_step, out, answers_out)                       \
    if (DuelSettings.step > last_step) {                                   \
        out = DuelSettings.timer * (SAVE_ANIMATION_SPEED + 1);             \
        answers_out = DuelSettings.timer * (SAVE_ANIMATION_SPEED + 1) * 4; \
    }

#define CHOSEN_BLINKS HAS_BIT(DuelSettings.timer, 2)

#define DRAW_ANSWER_CURSOR(position)            \
    {                                           \
        struct ObjAnime *cursor = SETUP_CURSOR; \
                                                \
        ObjAnimeSetPalette(cursor, 0);          \
        ObjAnimeDraw(cursor, position, 0, 1);   \
    }
#define CURSOR_AT_CHOICE (!DuelSettings.choice ? SCREEN_POSITION(48, 48) : SCREEN_POSITION(48, 112))

#endif
