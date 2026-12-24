#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SysState.h"
s32 F_0808A45C(void) {
    u32 grade;

    F_08089794(0);
    grade = F_080899DC(2);
    F_080897FC();
    F_08089850();
    DrawText(2, 9, TEXT_OUTLINE | TEXT_BLUE, str_practical_exam_grade);
    DrawText(2, 9, TEXT_WHITE, str_practical_exam_grade);
    DrawSjisNumber(192, 21, TEXT_OUTLINE | TEXT_WHITE, grade);
    DrawSjisNumber(192, 21, TEXT_BLUE, grade);
    F_080898CC();
    SysState.practical_exam_grade = grade;
    return 2;
}
