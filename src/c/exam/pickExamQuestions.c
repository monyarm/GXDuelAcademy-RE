#include "global.h"
#include "audio_ids.h"
#include "game/random.h"
#include "structs/ExamScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 Div(s32 a, s32 b);
void PlayMusic(enum Music song);
void ShowExamPoints(void);

#define CERTAIN 0x8000 /* a chance of 1 */

#define QUESTION(number) SaveData.exam_questions[number]
#define TAKE_QUESTION(number)             \
    screen->questions[picked] = (number); \
    QUESTION(number).picked = 1

/* goes round the questions until there are enough, and takes each that fits by `chance` */
#define PICK_BY_CHANCE(fits, max_tries)                           \
    for (; picked < count && tries < (max_tries); tries++) {      \
        u32 random = Random() & (CERTAIN - 1);                    \
                                                                  \
        if (!QUESTION(at).picked && (fits) && random <= chance) { \
            TAKE_QUESTION(at);                                    \
            picked++;                                             \
        }                                                         \
        if (++at >= EXAM_QUESTION_COUNT) at = 1;                  \
    }

/* what is still missing: the first ones that fit */
#define PICK_FIRST(fits)                          \
    if (picked < count)                           \
        for (i = 1; i < EXAM_QUESTION_COUNT; i++) \
            if (!QUESTION(i).picked && (fits)) {  \
                TAKE_QUESTION(i);                 \
                if (++picked == count) break;     \
            }

/* the ten questions of a written exam: ones never asked, then ones answered wrong, then the others */
s32 PickExamQuestions(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    s32 count = 10;
    u32 fresh = 0, wrong = 0, right = 0, picked = 0;
    u32 i;

    /* never used: the original has some test of the screen here, what it did is a guess */
    i = screen ? QUESTION(0).asked : 0;

    for (i = 1; i < EXAM_QUESTION_COUNT; i++)
        if (!QUESTION(i).asked) fresh++;
    if (fresh >= count) {
        u32 chance = Div(count * CERTAIN, fresh);
        u32 at = 1;
        u32 tries = 0;

        PICK_BY_CHANCE(!QUESTION(at).asked, 2000)
    }
    PICK_FIRST(!QUESTION(i).asked)

    if (picked < count) {
        u32 missing = count - picked;

        for (i = 1; i < EXAM_QUESTION_COUNT; i++)
            if (QUESTION(i).asked && !QUESTION(i).picked && !QUESTION(i).right) wrong++;
        if (wrong >= missing) {
            u32 chance = Div(missing * CERTAIN, wrong);
            u32 at = 1;
            u32 tries = 0;

            PICK_BY_CHANCE(!QUESTION(at).right, 2000)
        }
    }
    PICK_FIRST(!QUESTION(i).right)

    if (picked < count) {
        u32 missing = count - picked;
        u32 at = 1;
        u32 tries = 0;
        u32 chance;

        for (i = 1; i < EXAM_QUESTION_COUNT; i++)
            if (QUESTION(i).asked && !QUESTION(i).picked && QUESTION(i).right) right++;
        chance = right ? Div(missing * CERTAIN, right) : CERTAIN;
        PICK_BY_CHANCE(QUESTION(at).right, 4000)
    }
    PICK_FIRST(1)

    for (i = 1; i < EXAM_QUESTION_COUNT; i++) QUESTION(i).picked = 0;
    for (i = 0; i < count * 30; i++) {
        u32 a = Mod(Random(), count);
        u32 b = Mod(Random(), count);
        u16 swap = screen->questions[a];

        screen->questions[a] = screen->questions[b];
        screen->questions[b] = swap;
    }
    screen->progress = HALFWORD(0, count);
    screen->time_limit = 1200;
    screen->pass_score = 60;
    screen->answers = 0;
    screen->time_score = 0;
    ShowExamPoints();
    PlayMusic(MUSIC_WRITTEN_EXAM);
    return 1;
}
