#include "global.h"
#include "game/duel_results.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "strings/text_pool.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

s32 StringLength(const char *text);
extern const s32 font_desc_width[2][2];

#define LETTER_WIDTH font_desc_width[1][TextState.large]

/* what is counted; the line with its grade follows below it */
#define DRAW_HEADING(text)                      \
    DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, text); \
    y += 12

/* from the right edge to the left: "= points/most points" */
#define DRAW_POINTS(most)                          \
    x = 206;                                       \
    DrawText(x, y, TEXT_WHITE, str_points);        \
    x -= StringLength(str_points) * LETTER_WIDTH;  \
    DrawSjisNumber(x, y, TEXT_WHITE, most);        \
    x -= GetNumberWidth(most, 10);                 \
    DrawText(x, y, TEXT_WHITE, str_slash);         \
    x -= 24;                                       \
    DRAW_NUMBER_OUTLINED(x, y, TEXT_BLUE, points); \
    x -= 8 + GetNumberWidth(points, 10);           \
    DrawText(x, y, TEXT_WHITE, str_wide_equals);   \
    x -= 24

/* to the left of that: "count x each"; `width_of` is a number as wide as `each` */
#define DRAW_COUNT(each, width_of)                    \
    DRAW_NUMBER_OUTLINED(x, y, TEXT_DARK_GRAY, each); \
    x -= GetNumberWidth(width_of, 10);                \
    DRAW_OUTLINED(x, y, TEXT_DARK_GRAY, str_times);   \
    x -= LETTER_WIDTH * 2;                            \
    DRAW_NUMBER_OUTLINED(x, y, TEXT_RED, count)

/* the exams graded by how often the player did something */
#define COUNTING_EXAM(title, field, text, each, width_of) \
    DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, title);          \
    y += 24;                                              \
    points = Duelist[0].field;                            \
    count = points;                                       \
    points *= each;                                       \
    if (points > 300) points = 300;                       \
    DRAW_HEADING(text);                                   \
    DRAW_POINTS(300);                                     \
    DRAW_COUNT(each, width_of);                           \
    grade += points

/* the lines of the seven practical exams from `y` on; returns the grade, at most 300 */
s32 DrawPracticalExamDetails(s32 y) {
    s32 grade = 0;
    s32 count, points, x;

    switch (SysState.duel) {
        case PRACTICAL_EXAM_BATTLE:
            DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, str_practical_exam_1_battle);
            y += 24;
            points = Duelist[1].battle_damage;
            count = points;
            points *= 200;
            points /= 8000;
            if (points > 200) points = 200;
            DRAW_HEADING(str_total_damage_dealt_in_battle);
            DRAW_POINTS(200);
            DRAW_NUMBER_OUTLINED(x, y, TEXT_RED, count);
            y += 14;
            grade += points;

            count = Duelist[1].monsters_destroyed_in_battle;
            points = count * 10;
            if (points > 100) points = 100;
            DRAW_HEADING(str_of_monsters_destroyed_in_battle);
            DRAW_POINTS(100);
            DRAW_COUNT(10, 10);
            grade += points;
            break;
        case PRACTICAL_EXAM_SPELLS:
            COUNTING_EXAM(str_practical_exam_2_spells, spells_used, str_spells_used, 30, 30);
            break;
        case PRACTICAL_EXAM_TRAPS:
            COUNTING_EXAM(str_practical_exam_3_traps, traps_used, str_traps_used, 30, 30);
            break;
        case PRACTICAL_EXAM_DAMAGE:
            DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, str_practical_exam_4_damage);
            y += 24;
            count = Duelist[1].total_damage - Duelist[1].battle_damage;
            if (count < 0) count = 0;
            points = count;
            points *= 300;
            points /= 8000;
            if (points > 300) points = 300;
            DRAW_HEADING(str_non_battle_damage_dealt);
            DRAW_POINTS(300);
            DRAW_NUMBER_OUTLINED(x, y, TEXT_RED, count);
            grade += points;
            break;
        case PRACTICAL_EXAM_FUSION:
            COUNTING_EXAM(str_practical_exam_5_fusion, fusion_summons, str_of_fusion_summons, 50, 30);
            break;
        case PRACTICAL_EXAM_RITUAL:
            COUNTING_EXAM(str_practical_exam_6_ritual, ritual_summons, str_of_ritual_summons, 60, 30);
            break;
        case PRACTICAL_EXAM_SPECIAL_SUMMON:
            COUNTING_EXAM(str_practical_exam_7_special_summon, special_summons, str_of_special_summons, 30,
                          30);
            break;
    }
    return grade;
}
