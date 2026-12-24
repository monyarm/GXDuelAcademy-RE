#include "global.h"
#include "structs/StudentRankingScreen.h"

const u8 student_ranking_histogram[] = {
    0, 0, 0, 0, 0, 0, 1, 1, 1, 1, /* 0-99 */
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, /* 100-199 */
    2, 2, 2, 2, 2, 2, 2, 3, 4, 5, /* 200-299 */
    6, 7, 8, 8, 8, 7, 7, 7, 7, 7, /* 300-399 */
    7, 6, 4, 3, 1, 1, 1, 0, 0, 0, /* 400-499 */
};

/* in the order of GetRankedCharacter */
const u16 student_ranking_scores[NAMED_STUDENTS][2] = {
    {0, 0},     /* the player: from the exam */
    {280, 310}, /* Jaden */
    {120, 200}, /* Syrus */
    {100, 180}, /* Chumley */
    {380, 420}, /* Bastion */
    {420, 450}, /* Alexis */
    {400, 460}, /* Chazz */
    {470, 500}, /* Zane */
    {350, 380}, /* Jasmine */
    {350, 380}, /* Mindy */
    {300, 340}, /* Brier */
    {290, 340}, /* Beauregard */
    {345, 370}, /* Damon */
    {220, 290}, /* Blair */
    {260, 300}, /* Gerard */
};

/* no code reads this */
const u16 table_17D7466[] = {
    0, 0, 0, 0, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1, 1, 0, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0,
};
