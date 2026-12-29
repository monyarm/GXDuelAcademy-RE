#ifndef STUDENT_RANKING_SCREEN_H
#define STUDENT_RANKING_SCREEN_H

#include "characters.h"
#include "structs/SaveData.h"

#include "structs/ObjAnime.h"

#define STUDENT_COUNT  150
#define NAMED_STUDENTS 15 /* the player and 14 others (GetRankedCharacter) */

/* a student of the player's year with a name */
struct RankedStudent
{
    Character16 character;
    u16 score;
    Rank16 rank; /* 0xFFFF until the player has met them */
    u16 unused_6;
};

/* the ranking after the exams */
struct StudentRankingScreen
{
    u8 step;
    u8 substep;
    u8 timer;
    u8 unused_3;
    u16 known; /* a bit for each of the students the player has met */
    u16 unused_6;
    struct RankedStudent students[NAMED_STUDENTS]; /* the player first; then sorted by rank */
    u16 scroll_y:9;
    u16 scroll_x:9 __attribute__((packed));
    u16 rows:8 __attribute__((packed)); /* of tiles, the list's */
    struct ObjAnime page_arrow;
    struct ObjAnime scroll_arrow;
};
ASSERT_SIZE(StudentRankingScreen, 0xAC);

extern struct StudentRankingScreen StudentRankingScreen;

/* how many of the students without a name have 0-9 points, 10-19, .. */
extern const u8 student_ranking_histogram[];
/* the lowest and highest score of those with one */
extern const u16 student_ranking_scores[NAMED_STUDENTS][2];

#endif
