#include "global.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void F_08001DCC(u32, u32, u32);
void CallsFastClearMemory(void *dst, u32 size);

void InitExamScreen(struct ExamScreen *screen, void *npcs, u32 layer_buffer, u32 examiner) {
    SysState.exam_screen = screen;
    F_08001DCC(0, 0x1E0, 128);
    CallsFastClearMemory(screen, sizeof(struct ExamScreen));
    screen->time_left = 300;
    screen->time_limit = 300;
    screen->examiner = examiner;
    screen->layer_buffer = layer_buffer;
}
