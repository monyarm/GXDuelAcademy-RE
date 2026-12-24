#include "global.h"
#include "structs/SaveData.h"

s32 CountRightExamQuestions(void) {
    s32 count = 0;
    u32 i;

    for (i = 1; i <= 200; i++)
        if (SaveData.exam_questions[i].right) count++;
    return count;
}
