#include "global.h"
#include "structs/SaveData.h"

#define EXAM_DISPLAY (DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ)

s32 FadeInExam(void) {
    REG_DISPCNT = EXAM_DISPLAY;
    return (u16)FadeIn(SAVE_ANIMATION_SPEED + 1, (u32)&REG_DISPCNT, EXAM_DISPLAY);
}
