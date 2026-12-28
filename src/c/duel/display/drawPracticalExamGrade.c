#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SysState.h"
s32 DrawPracticalExamGrade(void) {
    u32 grade;

    InitResultTextCanvas(0);
    grade = DrawPracticalExamDetails(2);
    CopyResultCanvasToBg();
    InitResultLinesCanvas();
    DrawText(2, 9, TEXT_OUTLINE | TEXT_BLUE, str_practical_exam_grade);
    DrawText(2, 9, TEXT_WHITE, str_practical_exam_grade);
    DrawSjisNumber(192, 21, TEXT_OUTLINE | TEXT_WHITE, grade);
    DrawSjisNumber(192, 21, TEXT_BLUE, grade);
    CopyResultTextToBg();
    SysState.practical_exam_grade = grade;
    return 2;
}
