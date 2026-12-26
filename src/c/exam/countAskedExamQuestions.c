#include "global.h"
#include "structs/SaveData.h"

s32 CountAskedExamQuestions(void) {
    s32 count = 0;
    u32 i;

    for (i = 1; i <= 199; i++) {
        if (SaveData.exam_questions[i].asked) count++;
    }
    return count;
}
