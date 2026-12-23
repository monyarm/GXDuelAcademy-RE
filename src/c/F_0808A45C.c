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
    DrawText(2, 9, 0x2001, str_practical_exam_grade);
    DrawText(2, 9, 7, str_practical_exam_grade);
    F_080E089C(192, 21, 0x2007, grade);
    F_080E089C(192, 21, 1, grade);
    F_080898CC();
    SysState.practical_exam_grade = grade;
    return 2;
}
