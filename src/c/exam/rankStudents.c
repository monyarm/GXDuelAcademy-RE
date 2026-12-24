#include "global.h"
#include "structs/StudentRankingScreen.h"

extern const u8
    student_ranking_histogram[]; /* how many of the students without a name have 0-9 points, 10-19, .. */
extern const u16 student_ranking_scores[][2]; /* the lowest and highest score of those with one */
s32 Random(void);
u32 GetRankedCharacter(u16 place);
s32 CompareNumbers(const void *a, const void *b);
s32 CompareRanks(const void *a, const void *b);
s32 CompareNumbersBack(const void *a, const void *b);
void F_080E2908(void *items, u16 count, u16 size, s32 (*compare)(const void *, const void *));
s32 BinarySearch(const void *key, const void *base, u16 count, u16 size,
                 s32 (*compare)(const void *, const void *));

/* makes up the scores of the `count` students and ranks those the player knows */
void RankStudents(u16 *scores, s32 count) {
    u16 *next = scores;
    s32 i, n;

    for (i = 0; i < 50; i++) {
        for (n = 0; n < student_ranking_histogram[i]; n++) *next++ = Random() % 10 + i * 10;
    }
    for (i = 1; i < NAMED_STUDENTS; i++) {
        StudentRankingScreen.students[i].character = GetRankedCharacter(i);
        StudentRankingScreen.students[i].rank = 0xFFFF;
        StudentRankingScreen.students[i].score = 0;
        if (i != 0) {
            s32 above = Random() % (student_ranking_scores[i][1] - student_ranking_scores[i][0] + 1);
            s32 score = student_ranking_scores[i][0] + above;

            StudentRankingScreen.students[i].score = score;
            *next++ = score;
        }
    }
    *next = StudentRankingScreen.students[0].score;
    StudentRankingScreen.students[0].character = 0;
    StudentRankingScreen.students[0].rank = count;
    F_080E2908(scores, count, 2, CompareNumbers);
    for (i = 0; i < NAMED_STUDENTS; i++) {
        if (StudentRankingScreen.known >> i & 1) {
            switch (StudentRankingScreen.students[i].score) {
                case 500:
                    StudentRankingScreen.students[i].rank = 1;
                    break;
                case 0:
                    StudentRankingScreen.students[i].rank = 150;
                    break;
                default:
                    if (StudentRankingScreen.students[i].score != 0) {
                        s32 place = BinarySearch(&StudentRankingScreen.students[i].score, scores, count, 2,
                                                 CompareNumbersBack);

                        if (place < count) StudentRankingScreen.students[i].rank = place + 1;
                        else StudentRankingScreen.students[i].rank = 0xFFFF;
                    }
                    break;
            }
        }
    }
    F_080E2908(StudentRankingScreen.students, NAMED_STUDENTS, 8, CompareRanks);
}
